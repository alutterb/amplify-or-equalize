# Analysis plan for the economics round

Written on 8 December 2026, after the plan chunk (`chunks/e00-plan.md`) and before any line of analysis code was written or run and before any new query was sent to the publication database. The commit that adds this file is the dated record. The first round's plan is `analysis/plan.md`, and it is not changed.

The predictions these computations test are D1 to D3 and G7 in `records/predictions-economics.md`, committed before any search of this round. This file fixes the inputs, the formulas and the thresholds. A change made after a run is added at the end under "Amendments", with its date and reason, and the write-up reports it.

## What was already seen when this was written

This plan is weaker than a plan written blind, and the reader should know how.

- The tables of pay and of training time were opened while the sources were being collected, after the predictions were committed. Their values are in `sources/ledger.md`.
- Some of the arithmetic was done by hand at that time. The plan chunk gives one premium (1.46), one break-even premium (1.17) and one margin (0.25). The writer also worked out roughly the other three margins of D1 and the premium in three rows of the occupation table. So the writer knew, before writing this plan, that D1 would very likely hold and that D2 would very likely hold.
- Of the database's counts for 2026 two numbers were known, both from a note of the first round that the predictions file discloses: 21,099 sole-author independent articles and 4,829,234 university articles. The count of all independent articles for 2026 had not been queried.
- No lead of the worked example had been computed with the inputs fixed below. An earlier trial with different numbers had been.

What this plan still does is fix the method before any code exists, so that the notebook cannot be tuned to a result. The predictions themselves were written before any table was opened.

## What the numbers can and cannot say

- The pay tables give medians for everyone who holds a degree. A ratio of two medians is a description. It is not what a doctorate adds to one person's pay: people who take doctorates differ from those who do not in ability, field and occupation, and the tables mix ages.
- The margin computed from them is the kind of number a person weighing a research career can look up. It is not a forecast.
- The count of entrants covers one visible group, people who print *independent researcher* as their affiliation. Most of them are not paid for research. Read as a dilution of pay, their share of articles is an upper bound for that group, and it misses newcomers inside institutions.
- 2026 was not over on the day of the query, and records for it were still arriving.
- Every time of the newcomer in the worked example is an assumption. No source measures one.

## Inputs

All inputs go in one small table, `analysis/data/economics_inputs.csv`, with a name, a value, a unit, the ledger key and the place in the source. The notebook reads every published number from that table and none from memory.

| Input | Value | Source |
| --- | --- | --- |
| Median usual weekly earnings, 2025, full-time workers aged 25 and over: doctoral, master's, bachelor's degree | 2,307; 1,876; 1,578 dollars | [BLSEducationPays26] |
| Median years to a research doctorate, 2024, all fields, from the start of the doctoral program | 5.7 | [SED24] |
| The same for science and engineering; and for all fields from the start of graduate school | 5.6; 7.3 | [SED24] |
| Median annual salary, 2023, full-time employed college graduates, by highest degree (bachelor's, master's, doctorate), for all occupations, S&E occupations and five groups of S&E occupations | the rows quoted in the ledger | [NSCG23] |
| Median annual salary, 2023, doctoral scientists and engineers: all fields; astronomy and astrophysics, all and at most 5 years from the doctorate | 137,000; 130,000; 82,000 dollars | [SDR23] |
| The first pair of `paper.md`: the lead before, the lead with the AI, the expert's speed-up | 129/8, 9/2, 4 | `example_numbers`, `example_speedup` |

Assumptions, each named where it is used: a career of C = 40 years counted from the start of training; a discount rate r of 0 or 3% a year; a trainee paid the share σ = 0 or 1/2 of the comparison job's pay.

## Computations

**E1. The premium.** π0 = doctoral ÷ bachelor's weekly earnings. Reported beside it: doctoral ÷ master's.

**E2. The break-even premium.** b = 1 + (1 − σ) × V_T / V_W (`breakEven`, `training_repays_iff`), where V_T is the value today of one dollar a year over the T years of training and V_W the same over the working years from T to C. With discounting at the rate r, continuously: V_T = (1 − e^(−rT))/r and V_W = (e^(−rT) − e^(−rC))/r. With r = 0 they are T and C − T. Main case: T = 5.7, C = 40, and the four combinations of r and σ.

**E3. The margin (prediction D1).** margin = π0/b − 1 (`fixed_budget_margin`). D1 holds if all four margins of the main case lie between 0.05 and 0.45.

Reported whatever they show:

- the four margins with the premium over a master's degree. This is a lower bound, because part of the 5.7 years is a master's that the comparison person also took;
- the margin with T = 5.6, with T = 7.3, with C = 35 and with C = 45, each at r = 0 and σ = 0.

**E4. By kind of occupation (prediction D2).** For each of the seven rows of the occupation table: the premium of a doctorate over a bachelor's degree and over a master's degree, from the totals for both sexes, and the four margins of E3 with each. D2 holds if, in at least one of the five groups of S&E occupations, all four margins against a bachelor's degree are negative. The prediction said "by broad field". The table is by occupation, and this is the comparison it allows.

**E5. Newcomers a premium can absorb.** Under a fixed budget in the door case, n* = L × margin (`tolerable_newcomers`), for L = 129/8 and L = 9/2 and each margin of E3. For an elasticity ε: n*(ε) = L1 × (g^(ε−1) × (π0/b)^ε − 1) (`career_repays_door_iff`), for ε = 1/2, 1 and 2 with g = 4 and L1 = 9/2. A negative value means the career no longer repays even with no newcomer.

**E6. The table of scenarios and the figure.** The expert's pay factor (g^(ε−1) ÷ (1 + n/L1))^(1/ε) (`expert_pay_change_door`) for the first pair, for ε = 1/2, 1 and 2 and for n = 0, 0.005, 0.05, 0.5, 1, 2, 4.5 and 13.5 newcomers per expert. Beside it the room g^(ε−1) (`room_at_unchanged_pay`), and the pay factor b/π0 below which the career stops repaying (`career_repays_iff`), for the four combinations. For the case where the same newcomers contribute before and after: (1 + n/L0)/(1 + n/L1) under a fixed budget (`fixed_budget_both_in`).

The figure shows the pay factor against n on a logarithmic axis, one curve for each ε, with the band of b/π0 across it. It is drawn from the same function that fills the table.

**E7. Entrants so far (prediction D3).** Two queries, worded as the first round's M1 with the years extended to 2026, and two more that split the same counts by field. Their exact text is in `analysis/queries.py` under the names `e1_independent_2026`, `e1_university_2026`, `e1_independent_field_2026` and `e1_university_field_2026`. As in the first round they are sent without a key, a name or an email address, each response is saved under `analysis/data/raw/`, and a saved query is not sent again. Before this plan was committed the four were sent only to the database's free checker, which says whether a query is valid and what it costs and returns no counts. They cost 22 credits together.

- r(year) = 1000 × Independent(year) ÷ University(year). D3's first part holds if r(2026) is between 5 and 9. Its second part holds if r(2026) is under 10.
- The same counts read as crowding: c = Independent ÷ University is the newcomers' results over the experts' results (`crowd_is_results_ratio`). If every such article were paid from the experts' budget at the experts' price, the experts' pay factor under a fixed budget would be 1/(1 + c). We report c for 2025 and 2026 and, for each of the four margins, margin ÷ c, the number of times the entrants' output would have to grow against the experts' to use the margin up.
- r by year for the field the database calls Physics and Astronomy, for the worked example.

**E8. The worked example.** The result is one paper on a galaxy of this kind from its spectrum. The unit is one month of the lead author's full-time work.

The expert's times:

- From the observation to the first posting, four papers took 71, 374, at most 38 and 42 days ([Carnall23], [Glazebrook24], [deGraaff25], [Weibel25]; the notebook recomputes the days from the dates in the ledger). We take 2 months for everything from reducing the data to the posted paper. Assumption A1: a team's calendar time stands for its lead author's working time.
- Of those 2 months, 1.5 go to reducing the spectra, inferring the history of star formation, comparing with simulations and writing, and 0.5 to checking. Assumption A2. No source measures the split.
- Posing the question and designing the observation take 0.75 months. Assumption A3: this costs what writing one proposal costs, 116 hours [vonHippel15] at 160 hours a month.

Under the premise the AI takes the 1.5 months. The steps left are posing and checking, 1.25 months. Assumption A4: an AI that can solve hard research questions does the steps whose output can be handed over, and leaves choosing the question and vouching for the answer.

The newcomer's times are the expert's times multiplied, one multiple on the steps taken and one on the steps left. Three scenarios, none measured:

| Scenario | Multiple on the steps taken | Multiple on the steps left |
| --- | --- | --- |
| The tools are the barrier | 20 | 5 |
| Even | 10 | 10 |
| Judgment is the barrier | 5 | 20 |

For each scenario: the lead before (`leadBefore`), the lead after (`leadAfter_zero`), the expert's and the newcomer's speed-up, the newcomer's months for one result before and after, and whether the lead narrows or widens (`lead_narrows_iff`). The numbers are also checked in Lean.

Prediction G7 said the lead on the steps left would come out above 4.5 in the central case. With these inputs the lead on the steps left is the multiple we assume, which is at least 5 in every scenario. So G7 holds by our own choice and tests nothing. The write-up will say that and will not count it as a prediction that came true.

For the contest for telescope time we report what the telescope's own pages say: the hours available and asked for, the acceptance rate, who may apply and how proposals are judged. At the average acceptance rate, the proposals written for each one accepted cost 116 hours × 8.6. That is a description of a contest for a fixed number of hours. It is not a step time of the model.

## Order of work

1. E1 to E3 and E7's first two queries. This is the riskiest step named in the plan chunk. If D1 fails in sign, meaning a margin below zero in the main case, or if the queries cannot be run, the write-up falls back as the plan chunk says.
2. E4 to E6, the other two queries of E7, and E8.
3. The notebook `analysis/economics.ipynb`, run from a clean state, reproduces every number and the figure.

## What we will not do

- Estimate an elasticity of research spending from data. We cite the one published measurement and show three values as scenarios.
- Read a change in the entrants' rate after 2022 as an effect of AI.
- Choose among the scenarios of the worked example after seeing the leads.

## Amendments

**1. 8 December 2026, before any run.** The section on what was already seen said that one number of the 2026 counts was known. Two were, and the sentence now says so. The reviewer of the plan chunk pointed it out. No analysis code had been run and no query sent when this was corrected.

**2. 8 December 2026, after E7 was run.** The split by field showed something we had not expected. In the field of the worked example, Physics and Astronomy, independent articles rose from 263 in 2024 to 882 in 2025 and 4,847 in 2026, which is 39.6 per 1,000 university articles. A reader will ask what these articles are, so three look-ups were added. Two restrict both groups to works whose source is a journal, by year and field, as the first round's variant of M1 did (`e2_independent_journal_field_2026`, `e2_university_journal_field_2026`). One lists the sources of the field's independent articles of 2026 (`e2_independent_physics_source_2026`). We report what they show and draw no conclusion about cause. Before this amendment was committed the three were sent only to the free checker.

The figure also gains one curve beyond those planned: the fixed budget with the same newcomers counted at the first pair's old lead, 16.1.

**3. 8 December 2026, after E1 to E8 were run.** Two checks are added for the section that tries to break the estimate, and one table is printed in more detail. None changes a number already reported.

- The margin when the outside job's pay is multiplied by ω: π0/(ω × b) − 1 (`career_repays_outside_iff`), for ω = 1.1 and ω = 0.9, in the four combinations of E3.
- The share of a result's price that the seller of the AI can take before the margin is used up with no newcomer: 1 − b/π0 (`netPay_share`, `career_repays_iff`), in the four combinations.
- E8 also prints the months for each step of the worked example, which are the expert's months times the scenario's multiple.

**4. 8 December 2026, after the first review of the second section.** One check is added for the newcomer's side. It changes no number already reported.

- A newcomer's pay from research over the outside job's pay, at the experts' price under a fixed budget: π0/(L + n), where L is the lead with the AI and n the newcomers per expert (`newcomer_living_iff`). It is printed at n = 0, where it is largest, for the first pair's leads of 16.125 and 4.5 with the premium of E1, and for the three scenarios of E8 with the premium of physical and related scientists. A newcomer makes a living from research where it is at least 1.

**5. 8 December 2026, after the second section passed review.** Two computations on counts already fetched are added. Neither changes a number already reported.

- The share of the rise in independent articles from 2025 to 2026 that is outside journals, which the second section states in words.
- For the baseline of the standing prediction: the yearly growth of the journals-only rate from 2015 to 2022, and that pace carried on from 2022 to 2026 and 2027, as the first write-up's third test did for all works.
