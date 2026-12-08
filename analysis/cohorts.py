"""Measurements M5 and M6 of analysis/plan.md: draw random articles, pick an author, read the
author's count of works in every year, and write one small table per measurement.

Usage, from the repo root:
  python3 analysis/cohorts.py m5      two cohorts of authors already publishing (about 120 credits)
  python3 analysis/cohorts.py m6      authors of sole-author independent-researcher articles (about 110)
  python3 analysis/cohorts.py m6b     the same for sole-author university articles, as a control (about 20)

The pages the database returns are large, so they are kept outside the repository, in the folder
named by the environment variable BIG_DIR (default analysis/data/big, which git ignores). The
tables written to analysis/data/ hold counts only: no author names and no author identifiers.
"""
import csv
import json
import os
import pathlib
import random
import sys
import time
import urllib.parse

from openalex import API, get

SEED = 20261208
DATA = pathlib.Path(__file__).parent / "data"
BIG = pathlib.Path(os.environ.get("BIG_DIR", DATA / "big"))
INDEPENDENT_SOLO = 'raw_affiliation_strings.search.exact:"independent researcher",authors_count:1,type:article'
UNIVERSITY_SOLO = "authorships.institutions.type:education,authors_count:1,type:article"


def cached(name, url):
    """Fetch a URL once and keep the response under BIG."""
    path = BIG / f"{name}.json"
    if path.exists():
        return json.loads(path.read_text())
    body, limits = get(url)
    BIG.mkdir(parents=True, exist_ok=True)
    path.write_text(json.dumps(body))
    print(f"{name}: {limits.get('x-ratelimit-remaining')} credits left today", flush=True)
    time.sleep(0.2)
    return body


def sample_works(name, filters, n):
    """n random works matching the filters, the same ones every time."""
    works = []
    for page in range(1, n // 100 + 1):
        query = urllib.parse.urlencode({
            "filter": filters, "sample": n, "seed": SEED, "per_page": 100, "page": page,
            "select": "id,publication_year,authorships",
        })
        body = cached(f"{name}_page{page:02d}", API + "works?" + query)
        works += body["results"]
    return works


def author_years(name, author_ids):
    """Author id -> {year: works that year}, read from the author profiles 100 at a time."""
    years = {}
    ids = sorted(set(author_ids))
    for start in range(0, len(ids), 100):
        batch = ids[start:start + 100]
        query = urllib.parse.urlencode({
            "filter": "id:" + "|".join(batch), "per_page": 100, "select": "id,works_count,counts_by_year",
        })
        body = cached(f"{name}_authors{start // 100:03d}", API + "authors?" + query)
        for author in body["results"]:
            key = author["id"].rsplit("/", 1)[-1]
            years[key] = {c["year"]: c["works_count"] for c in author["counts_by_year"]}
    return years


def short(author_id):
    return author_id.rsplit("/", 1)[-1]


def m5():
    """One row per author: cohort year, works before it, in it, and in each of the six years after."""
    rng = random.Random(SEED)
    rows, notes = [], []
    for cohort in (2019, 2013):
        works = sample_works(f"m5_{cohort}", f"publication_year:{cohort},type:article", 3000)
        picked, without_profile = [], 0
        for work in works:
            ids = [short(a["author"]["id"]) for a in work["authorships"] if a["author"].get("id")]
            if ids:
                picked.append(rng.choice(sorted(ids)))
            else:
                without_profile += 1
        years = author_years(f"m5_{cohort}", picked)
        kept = [a for a in dict.fromkeys(picked) if a in years]
        for author in kept:
            y = years[author]
            prior = sum(count for year, count in y.items() if year < cohort)
            rows.append([cohort, prior, y.get(cohort, 0)] + [y.get(cohort + k, 0) for k in range(1, 7)])
        notes.append(
            f"cohort {cohort}: {len(works)} articles drawn, {without_profile} with no author profile,"
            f" {len(picked)} authors picked, {len(set(picked))} distinct, {len(kept)} profiles read"
        )
    with open(DATA / "m5_authors.csv", "w", newline="") as handle:
        writer = csv.writer(handle)
        writer.writerow(["cohort", "prior", "year0", "year1", "year2", "year3", "year4", "year5", "year6"])
        writer.writerows(rows)
    (DATA / "m5_notes.txt").write_text("\n".join(notes) + "\n")
    print("\n".join(notes))


def m6(name="m6", filters=INDEPENDENT_SOLO):
    """One row per sampled article: its year, whether its author has a profile, the author's works
    before that year and in that year, and whether an earlier row of the same year has the same
    author. The table holds no names, so the last column is what lets a reader count each author
    once."""
    rows, notes = [], []
    for year in (2019, 2025):
        works = sample_works(f"{name}_{year}", f"{filters},publication_year:{year}", 500)
        authors = []
        for work in works:
            ids = [short(a["author"]["id"]) for a in work["authorships"] if a["author"].get("id")]
            authors.append(ids[0] if ids else None)
        years = author_years(f"{name}_{year}", [a for a in authors if a])
        seen = set()
        for author in authors:
            if author in years:
                y = years[author]
                rows.append([year, 1, sum(c for yr, c in y.items() if yr < year), y.get(year, 0), int(author in seen)])
                seen.add(author)
            else:
                rows.append([year, 0, "", "", ""])
        with_profile = sum(1 for a in authors if a in years)
        notes.append(
            f"{year}: {len(works)} articles drawn, {with_profile} with an author profile that was read,"
            f" {len(seen)} distinct authors among them"
        )
    with open(DATA / f"{name}_authors.csv", "w", newline="") as handle:
        writer = csv.writer(handle)
        writer.writerow(["article_year", "has_profile", "works_before", "works_that_year", "repeat_author"])
        writer.writerows(rows)
    (DATA / f"{name}_notes.txt").write_text("\n".join(notes) + "\n")
    print("\n".join(notes))


def m6b():
    m6("m6b", UNIVERSITY_SOLO)


if __name__ == "__main__":
    {"m5": m5, "m6": m6, "m6b": m6b}[sys.argv[1]]()
