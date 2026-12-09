# The frame: title, abstract, claims, predictions, log, forecast, accountability, reproduction

*Chunk e05. Parts 1, 2, 3, 5, 9, 10, 11 and 12 of the write-up, and the appendix notes.*

## Title

1. An expert's lead is an exchange rate, not a wage: what an AI that narrows it does to a researcher's living
2. Does a narrower lead make research a worse living? It depends on who shares the budget
3. Where newcomers were shut out, a narrower lead cuts an expert's pay only through entrants

## Note

*Written by an AI model and reviewed by a second AI model, on a question set by the author. No person has checked it. The part on accountability says who did what. It builds on the first write-up, `paper.md`.*

The title is the third of three candidates. The author chose it after the reviews, which read the first as the title.

## Abstract

In a Lean-checked model with one price per result, an expert's lead over a newcomer is an exchange rate, not a wage: pay is buyers' spending divided by the field's size in experts, so under a fixed budget with newcomers shut out, an invented fall from 16.1 to 4.5 cuts pay only through entrants and divides by 3.6 how many a career absorbs. Six of eight advance model predictions held as stated, as did the data thresholds: on US medians a doctorate pays 1.46 times a bachelor's degree against a break-even of 1.08 to 1.29 on assumed career terms, and counted entrants publish under 1% as many articles as universities. With assumptions dropped, a discount on newcomers' results softens the cut, a closed budget removes it, a priced AI cuts pay by itself. Salaries are not prices, the astronomy example's newcomer times are assumed, and nobody has tested the claims.

## Claims ledger

The claims keep the plan's numbers (`chunks/e00-plan.md`); claim 4 is reworded to what the three scenarios gave. L1 is the lead with the AI and n the newcomers per expert. The *crowding* is the field's size counted in experts, after over before. The *break-even premium* is the pay ratio at which training just repays, and the *margin* is the actual premium over it, minus one.

| # | Claim | Evidence | What would show it false | Status |
| --- | --- | --- | --- | --- |
| 1 | At one price, with demand of one positive elasticity ε, an expert's pay changes by the factor (room ÷ crowding)^(1/ε). The room is the expert's own speed-up to the power ε − 1. With newcomers who could not contribute before and the same number of experts, the crowding is 1 + n/L1. The lead's direction does not fix that of pay. | Figure 1. `pay_factor`, `expert_pay_change_door`, `expert_pay_rises_iff_door`, `lead_narrows_pay_rises`, `lead_widens_pay_falls`. Six assumptions are dropped in part 6. | Data cannot refute a proof, only its use: a field with one price per result and a measured speed-up, ε, n and L1, whose experts' pay moved the other way. | Supported. Proved in Lean, not tested on any field. |
| 2 | Against research without the training, at one positive price and with an instant AI, a career repays its training exactly when the lead on the steps left is at least the break-even premium. For a US doctorate that premium is 1.08 to 1.29, far below the invented pair's 4.5. | `training_repays_with_ai_iff`, [SED24], and the break-even premiums in the notebook. | A break-even premium above 4.5 from the measured training time, in any of the four combinations. None is. | Supported in the model. The career's length, the discount rate and the trainee's pay are assumed. |
| 3 | At one price, with an outside job's pay unchanged, a fixed budget, the same experts, an instant AI and newcomers shut out before it, a career repays exactly while newcomers per expert are at most the lead on the steps left times the margin, 0.13 to 0.35 on US medians. Counted entrants publish under 1% as many articles as universities. | The table of margins. `career_repays_fixed_budget_door_zero_iff`, [BLSEducationPays26], [SED24], [NSCG23], and the counts of 8 December 2026. | As registered, a missed threshold of D1 or D3; neither was. Or spending on research shown to rise when results get cheaper, which would make the fixed budget too dark a case. | Partial. The theorem is proved. The premium compares medians, and the count is of one label people choose for themselves. |
| 4 | For the author's open problem the researcher's times rest on published dates and three assumptions, and every newcomer time is assumed. With an instant AI that leaves posing and checking, the lead narrows to 5, stays at 10 or widens to 20 in three scenarios that no measurement tells apart. | The table of the worked example. `galaxy_scenarios`, `lead_narrows_iff`, [Carnall23], [Glazebrook24], [deGraaff25], [Weibel25], [vonHippel15]. | A measured time of a newcomer on any step would replace a scenario. An AI shown to check such a result with no person would move checking into the steps taken. | Unsupported as an estimate. It is an illustration with one side grounded. |

## Predictions registered in advance

`records/predictions-economics.md` was committed on 8 December 2026 at 17:35 UTC (58c6ff9), before any search, query or proof of this round, and the thresholds of D1 to D3 in `analysis/plan-economics.md` at 18:32 (2656bd9), before any analysis code or new query. The appendix has every outcome, and three predictions about the loop itself.

| Prediction | Threshold | Outcome |
| --- | --- | --- |
| E1 to E8: eight statements of the pay model can be proved | as stated | Six held as stated. E4 and E6 needed one more hypothesis, that the AI makes the expert faster. |
| B1 to B5, B7, B10 and G1 to G6: what the tables and papers would say, recalled before they were opened | as stated | Held. B3 was checked for one of its two papers. |
| B6: the fall in employment of workers aged 22 to 25 in AI-exposed occupations | about 13% | Missed. The version we read says 19% [Canaries26]. |
| B8, B11: how much less pay scientists accept; the number of US doctorate holders and their median salary | about a quarter; 1.15 to 1.35 million, $115,000 to $140,000 | B8's direction held [Stern04], and B11's salary, $137,000 [SDR23]. B8's size and B11's count were not checked. |
| B9: a paper of 2025 or 2026 on what AI does to scientists' pay or employment, and none with the lead as an exchange rate | one, and none | The first missed as worded: [AgrawalMcHaleOettl26] is, by its abstract, about how much is produced. The second held over thirty-five searches. |
| D1: the margin over a bachelor's degree | 0.05 to 0.45 | Held, 0.13 to 0.35. |
| D2: a negative margin in at least one field | one | Held for kinds of occupation, which is what the table has: social scientists. |
| D3: independent articles of 2026 per 1,000 university articles | 5 to 9 | Held, 6.4. The writer already knew a part of that count. |
| G7: the lead on the steps left exceeds 4.5 in the central case | above 4.5 | Not a test: the multiples are ours, so it holds by construction. Its second part, on a hobbyist's budget, was not assessed. |

## Decision log

Times are UTC on 8 December 2026.

- **17:35 (58c6ff9).** Predictions committed. The first idea was already the exchange rate.
- **Proving, by 18:26 (82a1752).** E4 was false as stated: an expert the AI does not speed up gains nothing from elastic demand. The hypothesis went into Lean, and E6's at 18:35 (4d88510), after the plan's first review asked for it.
- **Searching, by 18:26 (446573a).** [Goolsbee98] has pay as a budget over a slow-moving number of researchers, and [AgrawalMcHaleOettl26] has two kinds of scientist. Neither has the lead as an exchange rate, which is what we claim as new.
- **As the round started.** The author added the open problem in astronomy. It became a section.
- **18:32 to 18:38 (2656bd9 to c4a0ab8).** The analysis plan, then the code, then the riskiest step. D1 and D3 held, and the fallback was not needed.
- **18:38 (d12e6de).** The reviewer scored the plan 84 and marked three points wrong. One was that claims 2 and 3 had lost hypotheses, so each claim got one theorem that states them all. The revision passed at 94.
- **18:45 (644c6db).** Physics and astronomy stood at 40 per 1,000. Three look-ups added by amendment showed most of that to be deposits in one repository, which ended any reading of the count as crowding.
- **18:55 (f08f978).** Each assumption of the headline theorem was dropped in Lean before the sections were written.
- **19:20 (ec17138).** The reviewer scored the estimate 85. One sentence had the count bounding the fall in pay, which is backwards, and one read a cap on applications as a limit on entry. The revision passed at 96.
- **19:20 (1a8573d).** The newcomer's own pay was missing. One theorem and one check were added by amendment.

## Standing prediction

The researcher model drafted both forecasts, and the author has committed to neither.

1. *Entrants (draft).* On 1 December 2027, run the queries e2_independent_journal_field_2026 and e2_university_journal_field_2026 of `analysis/queries.py` with their years extended to 2027. Independent articles in journals dated 2027 will number between 4.0 and 6.5 per 1,000 university articles in journals. Growth at the pace of 2015 to 2022, 26% a year, gives 4.6, and 2026 stood at 3.8 on 8 December 2026 with the year not over. A value above 6.5 would mean the door to journals is opening faster than it did before the tools.
2. *Pay (draft).* In the "Education pays" table of the US Bureau of Labor Statistics for 2027, median weekly earnings with a doctoral degree will be between 1.40 and 1.52 times those with a bachelor's degree. The ratio was 1.46 for 2025. A value below 1.40 would be the first sign in that table of the pressure the model describes. If the table is not out by 1 December 2028, the forecast is recorded as untested.

`[AUTHOR NEEDED]` The author's commitment to either forecast, or to a changed one.

Counterexamples go to the repository's issue page, https://github.com/alutterb/amplify-or-equalize/issues.

## Accountability

**The author decided** the question, the open problem of the worked example, the kinds of evidence (a small formal model checked in Lean, public data and published estimates, with a notebook), which model writes and which reviews, the pass mark of 90, and the stop after five failed revisions.

**The researcher model**, Claude Fable 5.2 at maximum effort, did the rest: the predictions, the theorems and their proofs, the searches, the choice of tables and queries, the three scenarios of the worked example, the analysis, the figure and this text, its title included. It followed three procedures from the library of [Kassis26], for scientific writing, citations and figures.

**The reviewer model**, Gemini 4 Neon at xhigh effort, reached through OpenRouter and run by OpenCode, read each section and then the assembled write-up, each in a fresh session with read-only tools, and gave a score. It could run the Lean build. It could not run the notebook or reach the web. Its reviews are in `reviews/`, one file a round, never edited. After the write-up passes, a third model, Claude Opus 5.5 at high effort, reads it once without the plan, the sections or the earlier reviews. It cannot run the Lean build. That read is advisory, and its place is `reviews/economics-heldout.md`.

**What verified each claim.** Lean checks every proof when the build runs, and `lean/Audit.lean` fails the build on an unfinished proof or an added axiom. The reviewer was given the exact statement of each cited theorem, to set beside the sentence that names it. The notebook recomputes every number from the table of published inputs and the database's saved answers, and the reviewer was given its outputs. A script looks up every quoted passage in the saved text of its source.

**No person has tested these claims.** The loop ran without a person in it.

`[AUTHOR NEEDED]` The author's own check of any claim, with its date, if the author makes one.

## Reproduction

The mathematics, from the root of the repository:

```
cd lean && lake exe cache get && lake build
```

It needs elan, which installs the Lean version pinned in `lean/lean-toolchain`. The first command downloads Mathlib's compiled files, and the build prints the axioms behind every theorem named here.

The numbers and Figure 1, with Python 3.14:

```
pip install -r analysis/requirements.txt
cd analysis && jupyter nbconvert --to notebook --execute --inplace economics.ipynb
```

It takes a few seconds on a laptop processor (Intel Core i7-1280P) and needs no GPU. The notebook reads the published numbers from `analysis/data/economics_inputs.csv` and the database's answers of 8 December 2026 from `analysis/data/raw/`. It sends nothing to the network.

## Appendix notes

### The model predictions and their theorems

E1 is `pay_ratio_at_one_price`, and `pay_ratio_eq_lead` under a fixed budget. E2 is `fixed_budget_door`. E3 is `fixed_budget_both_in`, `fixed_budget_pay_falls_iff_lead_narrows`, `fixed_budget_both_in_bound` and, for the newcomer, `newcomer_fixed_budget_both_in`. E4 is `expert_pay_change_door` with `pay_factor_two_parts`. Its sentence about no newcomers holds as `expert_pay_rises_alone_iff`, for an expert the AI makes faster, and its sentence about ε = 1 is `payAt_one`. E5 is `lead_narrows_pay_rises` and `lead_widens_pay_falls`. E6 is `room_at_unchanged_pay`, with `room_gt_one_iff` under the same added hypothesis. E7 is `training_repays_iff`, `breakEven_undiscounted` and `training_repays_in_research_iff`. E8 is `career_repays_fixed_budget_door_iff`.

### Predictions about the loop itself

From `records/predictions-economics.md`, like the others. The write-up fills in the last two rows when its own review is in.

| Prediction | Threshold | Outcome |
| --- | --- | --- |
| C1: the reviewer marks as wrong a sentence that says more than the theorem or source behind it | at least once | Held, in the first review of the plan and again in the first review of the estimate. |
| C2: every chunk passes within three review rounds | three | Held so far. The plan passed in two rounds, the first section in one, the second in two, and the worked example and the tests in one each. |
| C3: the reviewer's credit runs out at least once before the write-up is reviewed | it does | Not so far. |

### The predictions about sources, one by one

| Prediction | Outcome |
| --- | --- |
| B1: doctorate over bachelor's median weekly earnings between 1.35 and 1.55 | Held, 1.46 [BLSEducationPays26]. |
| B2: median years from the start of a doctoral program, science and engineering, between 5.5 and 6.5 | Held, 5.6 [SED24]. |
| B3: the long-run response of business research spending to its cost is near 1 and the short-run response well below | Held for [BloomGriffithVanReenen02], read in abstract. The second paper named was not opened. |
| B4: when governments spend more on research, a large part goes into researchers' pay | Held [Goolsbee98], read in abstract. |
| B5: no measurable effect of chatbots on earnings or hours, with effects above about 1% ruled out | Held [HumlumVestergaard25]. |
| B7: about 18 times as many researchers for the same progress in chips | Held [BloomJones20]. |
| B10: no published measurement of how a researcher's time on one result divides among posing, solving and checking | Held. None was found, and [Myers26] measures whole activities. |
| G1: under a year from observation to paper in at least three papers | Held: 71, at most 38 and 42 days [Carnall23] [deGraaff25] [Weibel25]. |
| G2: no published time of a newcomer on any step | Held. None was found in two searches aimed at it. |
| G3: AI agents succeed on well under half of a test of redoing astrophysics papers | Held, under 20% [ReplicationBench25]. |
| G4: the telescope's data become public after at most 12 months | Held [JWSTDataRights]. |
| G5: most simulations produce too few such galaxies | Held for the two simulations of [Weller25]. |
| G6: about 116 hours to write one grant proposal | Held [vonHippel15]. The writer recalled the number. |

### Margins by kind of occupation

Median salaries of full-time employed college graduates in 2023, by the kind of occupation they hold [NSCG23]. Each range is the lowest and the highest of the four margins, all with the 5.7 years of training of all fields [SED24] and a career of 40 years. The margins over a master's degree are lower bounds. The second row is science and engineering occupations taken together.

| Kind of occupation | Doctorate over bachelor's | Margins | Doctorate over master's | Margins |
| --- | --- | --- | --- | --- |
| All occupations | 1.41 | 0.09 to 0.30 | 1.18 | −0.08 to 0.09 |
| Science and engineering occupations | 1.18 | −0.09 to 0.09 | 0.98 | −0.24 to −0.09 |
| Biological, agricultural and other life scientists | 1.73 | 0.34 to 0.59 | 1.53 | 0.18 to 0.41 |
| Computer and mathematical scientists | 1.33 | 0.03 to 0.23 | 1.10 | −0.15 to 0.01 |
| Physical and related scientists | 1.70 | 0.32 to 0.57 | 1.49 | 0.15 to 0.37 |
| Social and related scientists | 1.03 | −0.20 to −0.04 | 1.08 | −0.16 to 0.00 |
| Engineers | 1.25 | −0.03 to 0.15 | 1.00 | −0.22 to −0.08 |

### The first pair's pay factor, case by case

The expert's pay with the AI over pay before, for the first pair of `paper.md`, with newcomers who could not contribute before (`expert_pay_change_door`). Figure 1 draws the three columns.

| Newcomers per expert | Elasticity 1/2 | Fixed budget | Elasticity 2 |
| --- | --- | --- | --- |
| 0 | 0.250 | 1.000 | 2.000 |
| 0.05 | 0.245 | 0.989 | 1.989 |
| 0.5 | 0.202 | 0.900 | 1.897 |
| 1 | 0.167 | 0.818 | 1.809 |
| 2 | 0.120 | 0.692 | 1.664 |
| 4.5 | 0.062 | 0.500 | 1.414 |
| 13.5 | 0.016 | 0.250 | 1.000 |

With the same newcomers in the field before and after, the fixed-budget factor is 0.928, 0.869, 0.778 and 0.640 at 0.5, 1, 2 and 4.5 newcomers per expert (`fixed_budget_both_in`).

### Entrants by year

Independent articles per 1,000 university articles, as the database stood on 8 December 2026. The year 2026 was not over. The journal columns restrict both groups to works whose source is a journal. An article with an author of each kind is counted in both groups.

| Year | All works | In journals | Physics and astronomy, all works | Physics and astronomy, in journals |
| --- | --- | --- | --- | --- |
| 2015 | 0.30 | 0.28 | 0.36 | 0.35 |
| 2019 | 0.71 | 0.71 | 0.95 | 0.90 |
| 2022 | 1.49 | 1.45 | 1.04 | 0.97 |
| 2023 | 1.82 | 1.75 | 2.07 | 1.98 |
| 2024 | 2.32 | 2.31 | 2.31 | 2.30 |
| 2025 | 2.97 | 2.69 | 7.34 | 3.51 |
| 2026 | 6.40 | 3.78 | 39.55 | 5.76 |

Of the 4,847 independent articles of 2026 in physics and astronomy, 3,981 are in the repository Zenodo and 158 in the repository PhilPapers. No journal has more than 40. Across all fields, 71% of the rise from 2025 to 2026 is outside journals.

### The contest for telescope time

The fourth yearly round of JWST had 8,500 hours, asked for about nine times over, and accepted one proposal in 8.6 [JWSTCycle4TAC]. The contest is open: "Investigators of any nationality or affiliation may submit" [JWSTSubmission]. Panels rank the proposals before they see who wrote them, "with the exception of a team expertise review for the highest-ranked proposals after ranking has been completed" [JWSTSelection]. If a proposal costs its lead author the 116 hours of a grant proposal [vonHippel15], the 8.6 written for each one accepted cost about 1,000 hours. By default a program's data become public 12 months after they are archived, and the largest programs' at once [JWSTDataRights].

### Fetching the data afresh

The saved answers are the record the notebook reads, and a query whose answer is saved is not sent again. To ask the database again, delete the files of `analysis/data/raw/` whose names start with e1 or e2, then run `python3 analysis/openalex.py run economics` and `python3 analysis/openalex.py run e2_independent_journal_field_2026 e2_university_journal_field_2026 e2_independent_physics_source_2026`. The seven queries cost 43 credits, well inside what the database allows in a day without a key. The database keeps taking in records, so fresh counts will differ from those of 8 December 2026.
