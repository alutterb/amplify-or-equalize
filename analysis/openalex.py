"""Ask OpenAlex a question once and keep the answer.

Usage, from the repo root:
  python3 analysis/openalex.py check              what each query of the plan would cost (free)
  python3 analysis/openalex.py run <name> ...     run the named queries and save the responses
  python3 analysis/openalex.py run smallest       run the riskiest step's three queries
  python3 analysis/openalex.py run all            run every query of the plan not yet saved
  python3 analysis/openalex.py run followups      run the look-ups added by the second amendment
  python3 analysis/openalex.py run economics      run the four queries of analysis/plan-economics.md

A response is saved under analysis/data/raw/<name>.json together with the query, the time and the
credits it cost. A query whose file exists is not sent again, so the saved files are the record
the notebook reads. No key, name or email address is sent.
"""
import json
import pathlib
import sys
import time
import urllib.error
import urllib.parse
import urllib.request

from queries import ECONOMICS, ECONOMICS_FOLLOWUPS, FOLLOWUPS, QUERIES, SMALLEST

API = "https://api.openalex.org/"
RAW = pathlib.Path(__file__).parent / "data" / "raw"
AGENT = "research-notebook/0.1"


def get(url):
    """One GET. Returns the parsed body and the rate-limit headers."""
    request = urllib.request.Request(url, headers={"User-Agent": AGENT})
    try:
        with urllib.request.urlopen(request, timeout=180) as response:
            body = json.load(response)
            headers = dict(response.headers.items())
    except urllib.error.HTTPError as error:
        sys.exit(f"HTTP {error.code} for {url}\n{error.read()[:500].decode(errors='replace')}")
    limits = {k.lower(): v for k, v in headers.items() if k.lower().startswith("x-ratelimit")}
    return body, limits


def check(oql):
    """What the free checker says about a query: its price in credits."""
    body, _ = get(API + "query/oql/" + urllib.parse.quote(oql, safe=""))
    return body["check"]["cost"]["credits"]


def run(name, oql):
    """Send one query unless its response is already saved. Returns the saved record."""
    path = RAW / f"{name}.json"
    if path.exists():
        return json.loads(path.read_text())
    body, limits = get(API + "?oql=" + urllib.parse.quote(oql, safe=""))
    record = {
        "name": name,
        "oql": oql,
        "fetched": time.strftime("%Y-%m-%dT%H:%M:%SZ", time.gmtime()),
        "credits_used_today": limits.get("x-ratelimit-credits-used"),
        "credits_remaining_today": limits.get("x-ratelimit-remaining"),
        "response": body,
    }
    RAW.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(record, indent=1, ensure_ascii=False) + "\n")
    print(f"{name}: saved, {record['credits_remaining_today']} credits left today")
    time.sleep(1.1)  # a search with many ORs is limited to one a second without a key
    return record


if __name__ == "__main__":
    command, names = sys.argv[1], sys.argv[2:]
    if command == "check":
        total = 0
        for name, oql in QUERIES.items():
            cost = check(oql)
            total += cost
            print(f"{cost:4d}  {name}")
        print(f"{total:4d}  total")
    elif command == "run":
        if names == ["smallest"]:
            names = SMALLEST
        elif names == ["all"]:
            names = list(QUERIES)
        elif names == ["followups"]:
            names = list(FOLLOWUPS)
        elif names == ["economics"]:
            names = list(ECONOMICS)
        for name in names:
            run(name, {**QUERIES, **FOLLOWUPS, **ECONOMICS, **ECONOMICS_FOLLOWUPS}[name])
