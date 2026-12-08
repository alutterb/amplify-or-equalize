"""The numbers of the economics round, as fixed in analysis/plan-economics.md.

Every published number is read from analysis/data/economics_inputs.csv, and every database count
from a saved response under analysis/data/raw/. Each formula names the Lean theorem it comes from.
Run from the repo root:  python3 analysis/economics.py
"""
import csv
import datetime
import json
import math
import pathlib

DATA = pathlib.Path(__file__).parent / "data"

# The first pair of paper.md (example_numbers, example_speedup).
LEAD_BEFORE, LEAD_AFTER, SPEEDUP = 129 / 8, 9 / 2, 4
CAREER = 40  # years from the start of training, an assumption
# Discount rate a year, and the trainee's pay as a share of the comparison job's pay.
COMBINATIONS = [(0.0, 0.0), (0.0, 0.5), (0.03, 0.0), (0.03, 0.5)]
ELASTICITIES = [0.5, 1, 2]
NEWCOMERS = [0, 0.005, 0.05, 0.5, 1, 2, 4.5, 13.5]
OCCUPATIONS = {
    "all": "All occupations",
    "se": "S&E occupations",
    "life": "Biological, agricultural and other life scientists",
    "computing": "Computer and mathematical scientists",
    "physical": "Physical and related scientists",
    "social": "Social and related scientists",
    "engineers": "Engineers",
}
SE_GROUPS = ["life", "computing", "physical", "social", "engineers"]
PAPERS = ["Carnall23", "Glazebrook24", "deGraaff25", "Weibel25"]
# The worked example, in months of full-time work: the expert's time on the steps the AI takes
# and on the steps it leaves (posing 0.75 and checking 0.5), then the newcomer's multiples.
EXPERT_TAKEN, EXPERT_LEFT = 1.5, 1.25
EXPERT_POSE, EXPERT_CHECK = 0.75, 0.5  # the two steps left; they add up to EXPERT_LEFT
SCENARIOS = {"The tools are the barrier": (20, 5), "Even": (10, 10), "Judgment is the barrier": (5, 20)}


def inputs():
    """Name -> value from the table of published inputs. Numbers become floats."""
    table = {}
    with open(DATA / "economics_inputs.csv", newline="") as file:
        for row in csv.DictReader(file):
            table[row["name"]] = row["value"] if row["unit"] == "date" else float(row["value"])
    return table


def value_of_years(start, end, rate):
    """Value today of one dollar a year from year `start` to year `end`, discounted continuously."""
    if rate == 0:
        return end - start
    return (math.exp(-rate * start) - math.exp(-rate * end)) / rate


def break_even(training, career, rate, share):
    """The premium at which training repays (breakEven, training_repays_iff)."""
    return 1 + (1 - share) * value_of_years(0, training, rate) / value_of_years(training, career, rate)


def margin(premium, b):
    """How much crowding a premium can take before training stops repaying (fixed_budget_margin)."""
    return premium / b - 1


def pay_factor(newcomers, elasticity, lead=LEAD_AFTER, speedup=SPEEDUP):
    """The expert's pay after over before, in the door case (expert_pay_change_door)."""
    return (speedup ** (elasticity - 1) / (1 + newcomers / lead)) ** (1 / elasticity)


def tolerable(premium, b, elasticity=1, lead=LEAD_AFTER, speedup=SPEEDUP):
    """Newcomers per expert at which the career just repays (career_repays_door_iff)."""
    return lead * (speedup ** (elasticity - 1) * (premium / b) ** elasticity - 1)


def margins(premium, training, career=CAREER):
    """The margin for each of the four combinations of discount rate and trainee's share."""
    return [margin(premium, break_even(training, career, r, s)) for r, s in COMBINATIONS]


def response(name):
    """One saved response of the database."""
    return json.loads((DATA / "raw" / f"{name}.json").read_text())["response"]


def counts(name, field=None):
    """Year -> count, from one saved response split by year. With a field, the response must
    also be split by field, and the count is that field's."""
    if field is None:
        return {int(g["key"]): g["count"] for g in response(name)["group_by"]}
    return {
        int(g["key"]): sum(f["count"] for f in g["groups"] if f["key_display_name"] == field)
        for g in response(name)["group_by"]
    }


def print_rates(numerator, denominator):
    """A table of two yearly counts and the first per 1,000 of the second."""
    print("  year  independent  university  per 1,000")
    for year in sorted(numerator):
        print(f"  {year}  {numerator[year]:11d}  {denominator[year]:10d}  {1000 * numerator[year] / denominator[year]:9.3f}")


def report_margins():
    """E1 to E3: the premium, the break-even premium and the margin, with prediction D1."""
    x = inputs()
    training = x["years_doctoral_program"]
    over_bachelors = x["weekly_doctoral"] / x["weekly_bachelors"]
    over_masters = x["weekly_doctoral"] / x["weekly_masters"]
    print(f"E1. Premium of a doctorate over a bachelor's degree {over_bachelors:.3f}, over a master's {over_masters:.3f}")
    print(f"E2 and E3. Training {training} years in a career of {CAREER}")
    print("  discount  trainee's share  break-even  margin over bachelor's  margin over master's")
    for (r, s), m_b, m_m in zip(COMBINATIONS, margins(over_bachelors, training), margins(over_masters, training)):
        b = break_even(training, CAREER, r, s)
        print(f"  {r:8.0%}  {s:15.1f}  {b:10.3f}  {m_b:21.3f}  {m_m:20.3f}")
    main = margins(over_bachelors, training)
    print(f"  D1 holds if all four margins over a bachelor's degree are between 0.05 and 0.45: "
          f"{all(0.05 <= m <= 0.45 for m in main)} (they run from {min(main):.3f} to {max(main):.3f})")
    print("  Margin over a bachelor's degree at no discount and no trainee pay, one input changed:")
    for label, t, c in [
        ("training 5.6 years (science and engineering)", x["years_doctoral_program_se"], CAREER),
        ("training 7.3 years (from the start of graduate school)", x["years_graduate_school"], CAREER),
        ("career 35 years", training, 35),
        ("career 45 years", training, 45),
    ]:
        print(f"    {label}: {margin(over_bachelors, break_even(t, c, 0, 0)):.3f}")


def report_occupations():
    """E4: the same margins by kind of occupation, with prediction D2."""
    x = inputs()
    training = x["years_doctoral_program"]
    print("E4. By kind of occupation: premium of a doctorate, and the lowest and highest of the four margins")
    print(f"  {'':52s}  over bachelor's          over master's")
    negative = []
    for key, label in OCCUPATIONS.items():
        over_b = x[f"salary_{key}_doctorate"] / x[f"salary_{key}_bachelors"]
        over_m = x[f"salary_{key}_doctorate"] / x[f"salary_{key}_masters"]
        m_b, m_m = margins(over_b, training), margins(over_m, training)
        print(f"  {label:52s}  {over_b:.2f}  {min(m_b):+.2f} to {max(m_b):+.2f}   "
              f"{over_m:.2f}  {min(m_m):+.2f} to {max(m_m):+.2f}")
        if key in SE_GROUPS and max(m_b) < 0:
            negative.append(label)
    print(f"  D2 holds if all four margins over a bachelor's degree are negative in at least one of the "
          f"five S&E groups: {bool(negative)} ({', '.join(negative) or 'none'})")


def report_absorbed():
    """E5: newcomers per expert a premium can absorb before training stops repaying."""
    x = inputs()
    training = x["years_doctoral_program"]
    premium = x["weekly_doctoral"] / x["weekly_bachelors"]
    print("E5. Newcomers per expert at which the career just repays, first pair")
    print("  discount  trainee's share  fixed budget, lead 16.1  lead 4.5  elasticity 1/2  elasticity 2")
    for r, s in COMBINATIONS:
        b = break_even(training, CAREER, r, s)
        print(f"  {r:8.0%}  {s:15.1f}  {tolerable(premium, b, lead=LEAD_BEFORE):23.2f}  {tolerable(premium, b):8.2f}"
              f"  {tolerable(premium, b, 0.5):14.2f}  {tolerable(premium, b, 2):12.2f}")
    print("  A negative number means the career no longer repays even with no newcomer.")


def report_scenarios():
    """E6: the expert's pay factor for the first pair, and where the career stops repaying."""
    x = inputs()
    training = x["years_doctoral_program"]
    premium = x["weekly_doctoral"] / x["weekly_bachelors"]
    print("E6. The expert's pay after over before, first pair, newcomers outside the door before")
    print("  newcomers per expert  " + "  ".join(f"elasticity {e:>3}" for e in ELASTICITIES))
    for n in NEWCOMERS:
        print(f"  {n:20}  " + "  ".join(f"{pay_factor(n, e):14.3f}" for e in ELASTICITIES))
    print("  room (experts the field can carry at the old pay, over before): "
          + ", ".join(f"{SPEEDUP ** (e - 1):g} at elasticity {e}" for e in ELASTICITIES))
    floors = [break_even(training, CAREER, r, s) / premium for r, s in COMBINATIONS]
    print(f"  the career stops repaying when the factor falls below {min(floors):.3f} to {max(floors):.3f}, "
          f"by combination: " + ", ".join(f"{f:.3f}" for f in floors))
    print("  fixed budget, the same newcomers contributing before and after:")
    for n in [0.5, 1, 2, 4.5]:
        factor = (1 + n / LEAD_BEFORE) / (1 + n / LEAD_AFTER)
        print(f"    {n} per expert: {factor:.3f}")


def report_entrants(independent="e1_independent_2026", university="e1_university_2026"):
    """E7: independent articles per 1,000 university articles, with prediction D3."""
    x = inputs()
    numerator, denominator = counts(independent), counts(university)
    print(f"E7. {independent} per 1,000 of {university}")
    print_rates(numerator, denominator)
    rate = 1000 * numerator[2026] / denominator[2026]
    print(f"  D3, first part, holds if the 2026 rate is between 5 and 9: {5 <= rate <= 9} ({rate:.3f})")
    print(f"  D3, second part, holds if it is under 10: {rate < 10}")
    main = margins(x["weekly_doctoral"] / x["weekly_bachelors"], x["years_doctoral_program"])
    for year in (2025, 2026):
        c = numerator[year] / denominator[year]
        print(f"  {year}: independent over university {c:.5f}, pay factor under a fixed budget {1 / (1 + c):.4f}; the entrants' output "
              f"would have to grow {min(main) / c:.0f} to {max(main) / c:.0f} times to use up the margin")


def report_field(field="Physics and Astronomy"):
    """E7, last part: the same rate for one field."""
    print(f"E7. The field {field}")
    print_rates(counts("e1_independent_field_2026", field), counts("e1_university_field_2026", field))


def report_journals(field="Physics and Astronomy"):
    """Second amendment: both groups restricted to works whose source is a journal."""
    x = inputs()
    main = margins(x["weekly_doctoral"] / x["weekly_bachelors"], x["years_doctoral_program"])
    independent, university = "e2_independent_journal_field_2026", "e2_university_journal_field_2026"
    for label, pick in (("all fields", None), (f"the field {field}", field)):
        numerator, denominator = counts(independent, pick), counts(university, pick)
        print(f"Journals only, {label}")
        print_rates(numerator, denominator)
        c = numerator[2026] / denominator[2026]
        print(f"  2026: independent over university {c:.5f}")
        if pick is None:
            print(f"  the entrants' output would have to grow {min(main) / c:.0f} to {max(main) / c:.0f} "
                  f"times to use up the margin")


def report_sources(name="e2_independent_physics_source_2026", rows=10):
    """Second amendment: where one field's independent articles of 2026 are."""
    body = response(name)
    total = body["summary"]["all"]["count"]
    print(f"The largest sources of the {total} articles of {name}")
    for g in body["group_by"][:rows]:
        print(f"  {g['count']:5d}  {100 * g['count'] / total:5.1f}%  {g['key_display_name']}")


def report_checks():
    """Third amendment: two checks on the margin over a bachelor's degree."""
    x = inputs()
    premium = x["weekly_doctoral"] / x["weekly_bachelors"]
    bs = [break_even(x["years_doctoral_program"], CAREER, r, s) for r, s in COMBINATIONS]
    for factor in (1.1, 0.9):
        m = [margin(premium, factor * b) for b in bs]  # career_repays_outside_iff
        print(f"Outside pay multiplied by {factor}: margins " + ", ".join(f"{v:.3f}" for v in m)
              + f" (from {min(m):.2f} to {max(m):.2f})")
    shares = [1 - b / premium for b in bs]  # netPay_share, career_repays_iff
    print("Share of a result's price the seller of the AI can take before the margin is used up, "
          "with no newcomer: " + ", ".join(f"{v:.3f}" for v in shares)
          + f" (from {min(shares):.0%} to {max(shares):.0%})")


def report_newcomer():
    """Fourth amendment: a newcomer's pay from research over the outside job's pay, with few newcomers."""
    x = inputs()
    premium = x["weekly_doctoral"] / x["weekly_bachelors"]
    physical = x["salary_physical_doctorate"] / x["salary_physical_bachelors"]
    print("A newcomer's pay from research over the outside job's pay, under a fixed budget, "
          "at most (newcomer_living_iff):")
    for label, lead in (("the first pair before", LEAD_BEFORE), ("the first pair with the AI", LEAD_AFTER)):
        print(f"  {label}, lead {lead:.3f}, premium {premium:.2f}: {premium / lead:.3f}")
    for label, (_, left) in SCENARIOS.items():
        print(f"  worked example, {label}, lead {left}, premium {physical:.2f}: {physical / left:.3f}")


def report_forecast():
    """Fifth amendment: where the rise of 2026 is, and the baseline of the standing prediction."""
    total = counts("e1_independent_2026")
    independent = counts("e2_independent_journal_field_2026")
    university = counts("e2_university_journal_field_2026")
    rise, in_journals = total[2026] - total[2025], independent[2026] - independent[2025]
    print(f"Independent articles rose by {rise} from 2025 to 2026, and by {in_journals} in journals: "
          f"{1 - in_journals / rise:.0%} of the rise is outside journals")
    rate = {year: 1000 * independent[year] / university[year] for year in independent}
    growth = (rate[2022] / rate[2015]) ** (1 / 7)
    print(f"Journals only: the rate grew {growth - 1:.1%} a year from 2015 to 2022. At that pace from 2022 it is "
          + " and ".join(f"{rate[2022] * growth ** (year - 2022):.2f} in {year}" for year in (2026, 2027))
          + f". Observed for 2026 so far: {rate[2026]:.2f}")


def days(paper):
    """Days from the observation to the first posting of one paper."""
    x = inputs()
    observed, posted = (datetime.date.fromisoformat(x[f"{w}_{paper}"]) for w in ("observed", "posted"))
    return (posted - observed).days


def report_example():
    """E8: the worked example."""
    x = inputs()
    print("E8. Days from the observation to the first posting: "
          + ", ".join(f"{paper} {days(paper)}" for paper in PAPERS))
    print(f"  one proposal: {x['proposal_hours']:.0f} hours, {x['proposal_hours'] / 160:.3f} months at 160 hours a month")
    print(f"  telescope: {x['telescope_hours_requested']:.0f} hours asked for {x['telescope_hours_available']:.0f}, "
          f"{x['telescope_hours_requested'] / x['telescope_hours_available']:.1f} times over; "
          f"{x['telescope_proposals_accepted']:.0f} of {x['telescope_proposals_submitted']:.0f} proposals accepted; "
          f"proposal hours for each one accepted {x['proposal_hours'] * x['telescope_proposals_per_acceptance']:.0f}")
    expert = EXPERT_TAKEN + EXPERT_LEFT
    print(f"  expert: {EXPERT_TAKEN} months on the steps taken, {EXPERT_LEFT} on the steps left, "
          f"speed-up {expert / EXPERT_LEFT:.2f}")
    print("  months for each step       pose  the steps taken  check")
    print(f"  {'expert':26s} {EXPERT_POSE:5.2f}  {EXPERT_TAKEN:15.2f}  {EXPERT_CHECK:5.2f}")
    for label, (taken, left) in SCENARIOS.items():
        print(f"  {label:26s} {left * EXPERT_POSE:5.2f}  {taken * EXPERT_TAKEN:15.2f}  {left * EXPERT_CHECK:5.2f}")
    print("  scenario                    newcomer's months before  after  lead before  lead after  newcomer's speed-up")
    for label, (taken, left) in SCENARIOS.items():
        before, after = taken * EXPERT_TAKEN + left * EXPERT_LEFT, left * EXPERT_LEFT
        direction = "narrows" if left < taken else "widens" if left > taken else "unchanged"
        print(f"  {label:26s}  {before:24.2f}  {after:5.2f}  {before / expert:11.2f}  {after / EXPERT_LEFT:10.2f}"
              f"  {before / after:19.2f}  {direction}")
    physical = x["salary_physical_doctorate"] / x["salary_physical_bachelors"]
    m = margins(physical, x["years_doctoral_program"])
    print(f"  physical and related scientists: premium over a bachelor's degree {physical:.2f}, "
          f"margins {min(m):.2f} to {max(m):.2f}")
    for label, (_, left) in SCENARIOS.items():
        print(f"    {label}: a fixed budget absorbs {left * min(m):.1f} to {left * max(m):.1f} newcomers per expert")


if __name__ == "__main__":
    report_margins()
    print()
    report_occupations()
    print()
    report_absorbed()
    print()
    report_scenarios()
    print()
    report_entrants()
    print()
    report_field()
    print()
    report_journals()
    print()
    report_sources()
    print()
    report_example()
    print()
    report_checks()
    print()
    report_newcomer()
    print()
    report_forecast()
