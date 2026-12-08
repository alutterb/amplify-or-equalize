"""Measurement M1, the door: papers from independent researchers per 1,000 university papers.

Reads the saved responses under analysis/data/raw/ and prints the yearly rate and the tests of
analysis/plan.md. Run from the repo root:  python3 analysis/door.py
"""
import json
import math
import pathlib

RAW = pathlib.Path(__file__).parent / "data" / "raw"
BEFORE, AFTER = (2018, 2019), (2024, 2025)
TREND_YEARS = range(2015, 2023)


def counts(name):
    """Year -> count, from one saved response that is split by year."""
    groups = json.loads((RAW / f"{name}.json").read_text())["response"]["group_by"]
    return {int(g["key"]): g["count"] for g in groups}


def rate(numerator, denominator):
    """Year -> numerator per 1,000 of the denominator."""
    return {year: 1000 * numerator[year] / denominator[year] for year in sorted(numerator)}


def mean(values):
    values = list(values)
    return sum(values) / len(values)


def fit_line(xs, ys):
    """Least-squares line through the points. Returns a function of x."""
    mx, my = mean(xs), mean(ys)
    slope = sum((x - mx) * (y - my) for x, y in zip(xs, ys)) / sum((x - mx) ** 2 for x in xs)
    return lambda x: my + slope * (x - mx)


def tests(r):
    """The three tests of M1 on a yearly rate r."""
    years = list(TREND_YEARS)
    line = fit_line(years, [r[y] for y in years])
    log_line = fit_line(years, [math.log(r[y]) for y in years])
    return {
        "quotient": mean(r[y] for y in AFTER) / mean(r[y] for y in BEFORE),
        "straight_line": {y: line(y) for y in AFTER},
        "constant_growth": {y: math.exp(log_line(y)) for y in AFTER},
        "growth_per_year": math.exp(log_line(2016) - log_line(2015)) - 1,
    }


def report(label, numerator_name, denominator_name):
    numerator, denominator = counts(numerator_name), counts(denominator_name)
    r = rate(numerator, denominator)
    t = tests(r)
    print(f"{label}: {numerator_name} per 1,000 of {denominator_name}")
    print("  year  numerator  denominator  per 1,000  growth of the rate")
    for year in sorted(r):
        growth = f"{r[year] / r[year - 1] - 1:+.1%}" if year - 1 in r else ""
        print(f"  {year}  {numerator[year]:9d}  {denominator[year]:11d}  {r[year]:9.3f}  {growth}")
    print(f"  test 1, mean {AFTER} over mean {BEFORE}: {t['quotient']:.2f} (D1 holds if at least 1.5)")
    for year in AFTER:
        print(
            f"  {year}: observed {r[year]:.3f}, straight line from 2015-2022 {t['straight_line'][year]:.3f}"
            f" (test 2), constant growth from 2015-2022 {t['constant_growth'][year]:.3f} (test 3)"
        )
    print(f"  growth per year of the constant-growth fit: {t['growth_per_year']:.1%}")
    print()


if __name__ == "__main__":
    report("Main series", "m1_independent", "m1_university")
    variants = [
        ("Wider phrase list", "m1_independent_wide", "m1_university"),
        ("One author only", "m1_independent_solo", "m1_university"),
        ("Journals only", "m1_independent_journal", "m1_university_journal"),
    ]
    for label, numerator_name, denominator_name in variants:
        if (RAW / f"{numerator_name}.json").exists() and (RAW / f"{denominator_name}.json").exists():
            report(label, numerator_name, denominator_name)
