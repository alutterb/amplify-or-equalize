"""The numbers the write-up reports from the publication data, computed from the committed files.

Each function reads saved responses under analysis/data/raw/ or a table under analysis/data/ and
returns plain rows. analysis/analysis.ipynb calls them and prints what they return. The plan the
measurements follow, with its dated amendments, is analysis/plan.md.
"""
import csv
import json
import math
import pathlib

import numpy as np

from door import AFTER, BEFORE, TREND_YEARS, counts, fit_line, mean, rate

DATA = pathlib.Path(__file__).parent / "data"
RAW = DATA / "raw"
YEARS = range(2015, 2026)
TOP_TENTH = "percent_citation_normalized_percentile_is_in_top_10_percent"
SEED = 20261208
RESAMPLES = 2000


def response(name):
    return json.loads((RAW / f"{name}.json").read_text())["response"]


def interval(values):
    """The middle 95% of a list of resampled values."""
    low, high = np.nanpercentile(values, [2.5, 97.5])
    return float(low), float(high)


# M0. Who publishes, by kind of institution.

def institution_types():
    """Year -> {kind of institution: articles with an author there, per 1,000 of the year's articles}."""
    table = {}
    for year in response("m0_institution_types")["group_by"]:
        table[int(year["key"])] = {g["key"]: 1000 * g["count"] / year["count"] for g in year["groups"]}
    return table


# M2. Who uses the writing help.

MARKER_FILES = {
    "independent": ("m2_independent_marker", "m2_independent_abstract"),
    "university": ("m2_university_marker", "m2_university_abstract"),
    "independent, one author": ("f3_independent_solo_marker", "f3_independent_solo_abstract"),
}


def marker_share(group, years=None):
    """Percent of abstracts with a marker word. By year, or pooled over the years given."""
    with_marker, with_abstract = (counts(name) for name in MARKER_FILES[group])
    if years is None:
        return {y: 100 * with_marker.get(y, 0) / with_abstract[y] for y in YEARS}
    return 100 * sum(with_marker.get(y, 0) for y in years) / sum(with_abstract[y] for y in years)


# M3. Across fields.

def by_year_and_field(name):
    """(year, field) -> count, from a saved response split by year and then by field."""
    table = {}
    for year in response(name)["group_by"]:
        for field in year["groups"]:
            table[int(year["key"]), field["key_display_name"]] = field["count"]
    return table


def fields(minimum=200):
    """One row per field with at least `minimum` independent articles in each period."""
    independent = by_year_and_field("m3_independent_field")
    university = by_year_and_field("m3_university_field")
    marker = by_year_and_field("m3_independent_marker_field")
    abstract = by_year_and_field("m3_independent_abstract_field")

    def total(table, field, years):
        return sum(table.get((y, field), 0) for y in years)

    rows = []
    for field in sorted({f for _, f in university}):
        before, after = total(independent, field, BEFORE), total(independent, field, AFTER)
        if before < minimum or after < minimum:
            continue
        r = {y: 1000 * independent.get((y, field), 0) / university[y, field] for y in YEARS}
        trend = fit_line(list(TREND_YEARS), [math.log(r[y]) for y in TREND_YEARS])
        marker_before = 100 * total(marker, field, BEFORE) / total(abstract, field, BEFORE)
        marker_after = 100 * total(marker, field, AFTER) / total(abstract, field, AFTER)
        rows.append({
            "field": field,
            "before": before,
            "after": after,
            "quotient": mean(r[y] for y in AFTER) / mean(r[y] for y in BEFORE),
            "against_trend": mean(r[y] for y in AFTER) / mean(math.exp(trend(y)) for y in AFTER),
            "marker_before": marker_before,
            "marker_after": marker_after,
            "marker_change": marker_after - marker_before,
        })
    return rows


def ranks(values):
    """Ranks from 1, with tied values sharing the mean of their ranks."""
    values = np.asarray(values)
    result = np.empty(len(values))
    result[np.argsort(values, kind="stable")] = np.arange(1, len(values) + 1)
    for value in np.unique(values):
        tied = values == value
        result[tied] = result[tied].mean()
    return result


def rank_correlation(xs, ys):
    """Spearman's correlation: the ordinary correlation of the two lists of ranks."""
    with np.errstate(invalid="ignore", divide="ignore"):
        return float(np.corrcoef(ranks(xs), ranks(ys))[0, 1])


def field_correlation(rows, column):
    """Rank correlation across fields between `column` and the change in marker share, with the
    middle 95% of 2,000 resamples of the fields."""
    xs = np.array([row[column] for row in rows])
    ys = np.array([row["marker_change"] for row in rows])
    rng = np.random.default_rng(SEED)
    resampled = []
    for _ in range(RESAMPLES):
        pick = rng.integers(0, len(rows), len(rows))
        resampled.append(rank_correlation(xs[pick], ys[pick]))
    return rank_correlation(xs, ys), interval(resampled)


# M4. Reach.

def top_tenth(name):
    """Year -> percent of the group's articles that are in the top tenth by citations."""
    return {int(g["key"]): g[TOP_TENTH] for g in response(name)["group_by"]}


def reach():
    """One row per year: the three percentages and the two quotients."""
    independent = top_tenth("m4_independent_top")
    university = top_tenth("m4_university_top")
    everything = top_tenth("m4_all_top")
    return {
        y: {
            "independent": independent[y],
            "university": university[y],
            "all": everything[y],
            "over_all": independent[y] / everything[y],
            "over_university": independent[y] / university[y],
        }
        for y in YEARS
    }


# F1. Which journals and repositories the independent articles are in.

def sources(name, rows=10):
    """The largest sources in one saved response: name, articles, percent of the total, and the
    percent of those articles in the top tenth by citations when the response has it."""
    body = response(name)
    total = body["summary"]["all"]["count"]
    return [
        (g["key_display_name"], g["count"], 100 * g["count"] / total, g.get(TOP_TENTH))
        for g in body["group_by"][:rows]
    ]


def high_citation_sources(year, least=20, share=50):
    """Among the 200 largest sources of the year's independent articles, those with at least
    `least` such articles of which at least `share` percent are in the top tenth by citations.
    Returns the sources, their articles as a percent of the year's independent articles, what the
    year's top-tenth percentage would be without them, and the percent of the year's
    independent articles with a marker word that are in them (2024 only, where that was looked up).
    The two thresholds were chosen after seeing the lists."""
    body = response(f"f1_independent_source_{year}")
    total = body["summary"]["all"]["count"]
    picked = [g for g in body["group_by"] if g["count"] >= least and g[TOP_TENTH] >= share]
    articles = sum(g["count"] for g in picked)
    in_top = sum(g["count"] * g[TOP_TENTH] / 100 for g in picked)
    overall = top_tenth("m4_independent_top")[year]
    result = {
        "sources": [(g["key_display_name"], g["count"], g[TOP_TENTH]) for g in picked],
        "articles": articles,
        "percent_of_articles": 100 * articles / total,
        "top_tenth_without_them": 100 * (overall / 100 * total - in_top) / (total - articles),
    }
    if year == 2024:
        marked = response("f1_independent_marker_source_2024")
        keys = {g["key"] for g in picked}
        inside = sum(g["count"] for g in marked["group_by"] if g["key"] in keys)
        result["percent_of_marker_articles"] = 100 * inside / marked["summary"]["all"]["count"]
    return result


# M5. Did the most published authors pull further ahead?

def cohort(year):
    """The authors of one cohort as an array: prior works, then works in years 0 to 6."""
    with open(DATA / "m5_authors.csv") as handle:
        rows = [row for row in csv.DictReader(handle) if int(row["cohort"]) == year]
    columns = ["prior"] + [f"year{k}" for k in range(7)]
    return np.array([[int(row[c]) for c in columns] for row in rows])


def cut(authors):
    """Drop authors with more than 500 prior works, order the rest by prior works, cut in three."""
    authors = authors[authors[:, 0] <= 500]
    authors = authors[np.argsort(authors[:, 0], kind="stable")]
    size = len(authors) // 3
    return authors[:size], authors[size:2 * size], authors[2 * size:]


def growth(part):
    """Works per author and year in years 5 and 6 (after), over the same in years 1 to 3 (baseline)."""
    return float(part[:, 6:8].mean() / part[:, 2:5].mean())


def thirds(authors):
    """For each third of a cohort: its baseline, its after, their quotient, and the share of the
    third with at least one work in years 5 and 6."""
    rows = []
    for name, part in zip(("bottom", "middle", "top"), cut(authors)):
        rows.append({
            "third": name,
            "authors": len(part),
            "prior_low": int(part[:, 0].min()),
            "prior_high": int(part[:, 0].max()),
            "baseline": float(part[:, 2:5].mean()),
            "after": float(part[:, 6:8].mean()),
            "growth": growth(part),
            "still_publishing": float(100 * (part[:, 6:8].sum(axis=1) > 0).mean()),
        })
    return rows


def cohort_ratio(late, early, low=0):
    """R of the plan, from the thirds of the two cohorts: (growth of the top third over growth of
    a lower third) in the late cohort, divided by the same in the early cohort. low=0 is the bottom
    third, low=1 the middle."""
    return (growth(late[2]) / growth(late[low])) / (growth(early[2]) / growth(early[low]))


def cohort_ratio_interval(low=0):
    """R with the middle 95% of 2,000 resamples of the authors within each cohort and third."""
    late, early = cut(cohort(2019)), cut(cohort(2013))
    rng = np.random.default_rng(SEED)
    resampled = []
    for _ in range(RESAMPLES):
        a = [part[rng.integers(0, len(part), len(part))] for part in late]
        b = [part[rng.integers(0, len(part), len(part))] for part in early]
        resampled.append(cohort_ratio(a, b, low))
    return cohort_ratio(late, early, low), interval(resampled)


# M6. Are the authors new?

def newcomers(name):
    """For each year of one table (m6: independent, m6b: university): the sampled sole-author
    articles, how many have an author with a profile, and the share of those whose author has no
    work in any earlier year. The share is given twice, counting every sampled article and counting
    each author once, each with the middle 95% of 2,000 resamples. Then, of the sampled articles by
    newcomers, the share whose author has five or more works in that same year."""
    with open(DATA / f"{name}_authors.csv") as handle:
        rows = list(csv.DictReader(handle))

    def share(new):
        rng = np.random.default_rng(SEED)
        resampled = [new[rng.integers(0, len(new), len(new))].mean() for _ in range(RESAMPLES)]
        low, high = interval(resampled)
        return {"share": float(100 * new.mean()), "low": 100 * low, "high": 100 * high}

    result = {}
    for year in (2019, 2025):
        sampled = [row for row in rows if int(row["article_year"]) == year]
        profiles = [row for row in sampled if row["has_profile"] == "1"]
        authors = [row for row in profiles if row["repeat_author"] == "0"]
        new = np.array([int(row["works_before"]) == 0 for row in profiles])
        new_authors = np.array([int(row["works_before"]) == 0 for row in authors])
        that_year = np.array([int(row["works_that_year"]) for row in profiles])
        result[year] = {
            "sampled": len(sampled),
            "with_profile": len(profiles),
            "by_newcomers": int(new.sum()),
            "articles": share(new),
            "authors": len(authors),
            "newcomers": int(new_authors.sum()),
            "per_author": share(new_authors),
            "new_or_no_profile": float(100 * (new.sum() + len(sampled) - len(profiles)) / len(sampled)),
            "by_newcomers_with_five_or_more": float(100 * (that_year[new] >= 5).mean()),
        }
    return result


__all__ = [
    "AFTER", "BEFORE", "YEARS", "cohort", "cohort_ratio_interval", "counts", "field_correlation", "fields",
    "high_citation_sources", "institution_types", "marker_share", "newcomers", "rate", "reach", "sources",
    "thirds", "top_tenth",
]
