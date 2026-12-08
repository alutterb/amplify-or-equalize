# Plan: from a lead to a living

## The question

The author's question for this round: "lets estimate the potential economic impact on researchers as a profession based on the findings. for example i see the advantage between expert and newcomer shrank from x16 to x4, so to what degree does that impact the conomic viability of being a researcher?" While the round was starting the author added: "let's also use an example open problem and compare the skill gap between researcher vs newcomer. One such question could be "Why did somme massive galaxies stop forming stars within the first two billion years after the Big Bang?""

The findings are those of `paper.md`. In its model one result costs a person their time on the steps an AI takes plus their time on the steps it leaves, and everyone shares one AI that takes no time. A person's output is results per unit of time. The expert's *lead* over a newcomer is the ratio of their outputs, and with the AI it becomes their lead on the steps left (`leadAfter_zero`). The 16 and the 4 are that write-up's invented first pair, in months: an expert who needs 6 to solve and 2 to pose and check, and a newcomer who needs 120 and 9. The lead falls from 16.1 to 4.5 (`example_numbers`).

The difficulty is that a lead is a ratio between two people, and a living is a level. For that same pair, the fall from 16.1 to 4.5 goes with the expert's pay doubling, staying where it was, or falling to a quarter (`example_elastic`, `example_inelastic`). Which one depends on two things the lead does not contain: whether more is spent on research when results get cheaper, and how many newcomers come in. So the question cannot be answered from the lead. The work is to say exactly what else it depends on, and to put measured numbers on as much of that as public data allow.

## The one idea

The lead is an exchange rate and not a wage. It says how many newcomers add up to one expert. An expert's pay is what is spent on research divided by the size of the field counted in experts.

## Terms

A field has experts like the expert of a pair and newcomers like the newcomer. Write n for the newcomers per expert, L0 for the lead before the AI and L1 for the lead with it, and g for the expert's own speed-up, their time for one result before divided by after.

- **One price.** Results are interchangeable, and each sells for the same price whoever made it. A person's *pay* is that price times their output.
- **A fixed budget.** The buyers of results, who are funders and employers, spend a set amount whatever the price. The price is then the budget divided by the number of results.
- **The elasticity of demand**, ε. When results get 1% cheaper the buyers take ε% more of them. With ε = 1 the amount spent does not change, which is the fixed budget (`payAt_one`). With ε above 1 more is spent when results get cheaper, and with ε below 1 less is.
- **Expert-equivalents.** The size of the field counted in experts: the experts, plus the newcomers divided by the lead (`expertEquivalents`). The field produces what that many experts would (`results_eq`).
- **The door**, from `paper.md`: a person contributes when one result fits in their time budget. In the *door case* the newcomers could not contribute before the AI and can with it. That is the case of the first pair.
- **The break-even premium**, b. A career that starts with years of training at low pay repays the training when trained pay is at least b times the pay of the alternative (`breakEven`, `training_repays_iff`). With no discounting and no pay during training, T years of training in a career of C years give b = C/(C − T) (`breakEven_undiscounted`).

The author's two phrases have to be made measurable. For "economic impact on researchers as a profession" we take three quantities: what an expert is paid, what a newcomer is paid, and how many experts the field carries at unchanged pay. For "economic viability of being a researcher" we take one test, asked against two alternatives: does a research career repay its training, compared with doing research untrained, and compared with the job the person would otherwise hold. The test is about money only. People also choose research for other reasons, and by one study of job offers "scientists do indeed pay to be scientists" [Stern04].

## What is already proved

The Lean project builds, and `lean/Audit.lean` checks that no theorem rests on an unproved step or an added axiom. Every statement below assumes one price and positive numbers of experts, times and budgets.

| Statement | Theorem |
| --- | --- |
| An expert's pay over a newcomer's is the lead, under a fixed budget and at any one price. | `pay_ratio_eq_lead`, `pay_ratio_at_one_price` |
| Under a fixed budget an expert is paid the budget divided by the field's size in expert-equivalents. Pay is unchanged exactly when that size is unchanged. So at unchanged pay it takes as many newcomers as the lead to displace one expert. | `pay_eq`, `fixed_budget_pay_unchanged_iff` |
| With demand of elasticity ε > 0, when the experts become g times as fast and the field goes from H to H′ expert-equivalents, an expert's pay is multiplied by (g^(ε−1) × H/H′)^(1/ε). | `pay_factor` |
| g^(ε−1) is the *room*: with that many times as many experts and no one else, pay is unchanged. | `room_at_unchanged_pay` |
| In the door case, with a machine time of zero or more, the factor is (g^(ε−1) ÷ (1 + n/L1))^(1/ε). The lead before does not appear. Pay rises exactly when the room exceeds 1 + n/L1. | `expert_pay_change_door`, `expert_pay_rises_iff_door` |
| Under a fixed budget in the door case the factor is 1/(1 + n/L1). The speed-up drops out too. | `fixed_budget_door` |
| Under a fixed budget with the same newcomers contributing before and after, the expert's factor is (1 + n/L0)/(1 + n/L1). It is below 1 exactly when the lead narrows, and then it is at least L1/L0. The newcomer's factor is (n + L0)/(n + L1). | `fixed_budget_both_in`, `fixed_budget_pay_falls_iff_lead_narrows`, `fixed_budget_both_in_bound`, `newcomer_fixed_budget_both_in` |
| With no newcomers, an expert whom the AI makes faster is paid more exactly when ε > 1. | `expert_pay_rises_alone_iff` |
| The lead can narrow while the expert's pay rises, and widen while it falls. | `lead_narrows_pay_rises`, `lead_widens_pay_falls` |
| Against untrained research, when trained and untrained sell at one price, training repays exactly when the lead is at least b. The price does not enter. | `training_repays_in_research_iff` |
| Against an outside job whose pay does not change: if research paid π times that job before and the expert's pay is then multiplied by ρ, the career repays exactly when π × ρ is at least b. | `career_repays_iff` |
| So under a fixed budget in the door case the career repays exactly while n is at most L1 × (π/b − 1). We call π/b − 1 the *margin*. For any ε the condition is `career_repays_door_iff`. | `fixed_budget_margin`, `tolerable_newcomers` |

Here is what the factor does, with the first pair. Its newcomer could not contribute before the AI, so the budget paid experts only. With the AI each newcomer who comes in counts as 1/4.5 of an expert. One newcomer per expert makes the field 1 + 1/4.5 = 11/9 experts large for the same budget, so each expert is paid 9/11 of what they were, a cut of 18%. With 4.5 newcomers per expert the field is twice as large and the expert's pay halves (`example_fixed_budget`). The expert's own speed-up, 4 times (`example_speedup`), does not appear. Everyone produces more, the price of a result falls by as much, and under a fixed budget the two cancel.

When spending responds to the price, the speed-up matters. Take ε = 2. Results from experts who are 4 times as fast are cheaper, buyers spend more, and the field can carry 4^(2−1) = 4 times as many experts at the old pay. That is the room. If no newcomer comes, the same experts share it, and each is paid twice as much. Newcomers fill the room at the exchange rate: 13.5 per expert count as 3 experts, the field is then 4 times its old size, and the expert's pay is back where it was (`example_elastic`). Take ε = 1/2 and the room is 1/2. Buyers spend less in total when results get cheaper, and with no newcomers at all the expert's pay falls to a quarter (`example_inelastic`).

The second pair of `paper.md` has a lead that widens, from 1.6 to 4. Under a fixed budget, with one newcomer per expert contributing before and after, the expert's pay rises by 30% and the newcomer's falls by 48% (`example_amplifying_pay`).

The headline theorem is `expert_pay_change_door`. It rests on assumptions that chunk `e04-breaks` will drop in turn, in Lean where the result is mathematics: that a newcomer's result sells for as much as an expert's; that newcomers are paid from the same spending as experts; that the AI costs researchers nothing; and that demand has one elasticity at every price. The last is not needed for the fixed-budget statements, and the general identity behind them holds for any change in spending (`fixed_budget_factor`).

## What is measured and what stays a scenario

The pay factor has four inputs. Two can be argued from the first round: L1 is the lead on the steps the AI leaves, and g follows from the expert's own split of time. Two cannot: ε and n.

- **How spending responds, ε.** We found one measurement, for firms' own research when its tax price changes: "a 10% fall in the cost of R&D stimulates just over a 1% rise in the level of R&D in the short-run, and just under a 10% rise in R&D in the long-run" [BloomGriffithVanReenen02]. Read with the cost of research as the price of a result, that is an ε near 0.1 at first and just under 1 in the long run. Nothing measures it for a fall in cost caused by AI, or for public funders. The write-up will show ε = 1 as the central case and ε = 1/2 and ε = 2 beside it, as scenarios.
- **How many newcomers, n.** The first round counted one visible group, articles from people who print *independent researcher* as their affiliation: 2.98 per 1,000 university articles in 2025. This round adds 2026, as a look-up registered in advance (prediction D3).
- **The premium, π, and the training time.** US tables give both: median weekly earnings by degree [BLSEducationPays26], median salaries by degree within kinds of occupation [NSCG23], and the median time to a doctorate [SED24]. The break-even premium and the margin are computed from them (prediction D1).
- **Pay so far.** Two studies say AI has not moved pay yet. In Danish records for eleven occupations, "AI chatbots have had no significant impact on earnings or recorded hours in any occupation, with confidence intervals ruling out effects larger than 1%" [HumlumVestergaard25]. In US payroll records the change is in hiring of the young, and "Adjustment is occurring through employment rather than base compensation" [Canaries26]. Neither is about researchers.

The theorems hold for any split of the work. The premise of the first round, that the models can solve hard research questions, decides which steps are taken, and so what L1 and g are and whether newcomers come in numbers. The tables describe 2023 to 2025. Whatever AI had done to research by then is in them, and they cannot show what happens if the premise comes to hold. So the estimate is a statement of the form: if the premise holds and n newcomers per expert come in, then this happens to pay, and this many is what the measured premium can absorb.

## The worked example

The author's example is a good one to set beside the Erdős problems of `paper.md`, because an answer to it cannot be checked by a machine. Two leading simulations produce too few such galaxies, "by up to ∼ 2 dex" [Weller25], which is about a hundred times, and that is why the question is open.

Chunk `e03-example` will split one result on this question, a paper that tests an explanation against the spectrum of one or more galaxies, into steps: posing the question, winning the data, reducing the spectra, inferring the history of star formation, comparing with simulations, checking, and writing. For each step it will give the time of an established researcher and of a newcomer, and say whether an AI that meets the premise takes the step over.

What can be grounded in checked sources: the days between observation and first posting in four discovery papers [Carnall23] [Glazebrook24] [deGraaff25] [Weibel25]; the telescope's fixed budget of 8,500 hours, asked for about nine times over [JWSTCycle4TAC]; when its data become public [JWSTDataRights] and that reduced spectra are published [DJA]; the hours one grant proposal takes [vonHippel15]; what AI systems do on this kind of work today, where on a test of redoing published astrophysics papers "even the best-performing language models score under 20%" [ReplicationBench25]; and what checking means here, since the inferred history depends on choices the data cannot settle [Nanayakkara25]. What cannot: every time of the newcomer. We found no measurement of one, so each will be a named assumption with a range, and the leads will be computed from them with the theorems of `paper.md` and checked in Lean.

We expect the lead on the steps left to come out above 4.5 in the central case (prediction G7), and the example to say what it cannot show: the real lead, which needs the newcomer's times measured.

## Claims

| # | Claim | Evidence | What would show it false |
| --- | --- | --- | --- |
| 1 | At one price, an expert's pay changes by the factor (room ÷ crowding)^(1/ε). The room is the expert's own speed-up to the power ε − 1. In the door case the crowding is 1 + n/L1, and the lead before the AI does not appear. The direction of the lead does not fix the direction of pay. | `pay_factor`, `expert_pay_change_door`, `expert_pay_rises_iff_door`, `lead_narrows_pay_rises`, `lead_widens_pay_falls` | A proof cannot be refuted by data. Its use can: a field where results sell at one price and the four inputs are measured, whose experts' pay moved the other way. |
| 2 | Against untrained research, a research career repays its training exactly when the lead on the steps left is at least the break-even premium. For a US doctorate that premium is a little above 1, so a lead of 4.5 is far above it, as 16.1 was. | `training_repays_in_research_iff`, `leadAfter_zero`, [SED24]. One break-even premium is worked out below, 1.17. The other three wait for the analysis plan. | A break-even premium above 4.5 from the measured training time, under any of the four combinations of prediction D1. |
| 3 | Against an outside job, under a fixed budget in the door case, a research career repays its training exactly while the newcomers per expert stay at most the lead on the steps left times the margin. On US medians the margin is between 0.05 and 0.45. The entrants that can be counted so far are under 1% of university articles. | `career_repays_iff`, `fixed_budget_margin`, `tolerable_newcomers`, and the measurements of `analysis/plan-economics.md`. Not yet run. | The thresholds of predictions D1 and D3 are missed. Or research spending is shown to rise more than in proportion when results get cheaper, which would make the fixed budget too dark a case. |
| 4 | For the author's open problem, under the premise, the steps left are posing the question, winning the data and checking. The lead on them is above 4.5 in the central case, under named assumptions about the newcomer. | Sources named above, Lean-checked arithmetic. Not yet written. | Measured times of a newcomer that put the lead on the steps left under 4.5. |

Claims 2 to 4 are written as predicted on 8 December 2026 (`records/predictions-economics.md`). If the numbers say otherwise, the claim changes and the miss is reported.

## Which versions can be proved, refuted or only tested

- *Proved:* the statements in the table of theorems.
- *Refuted:* *a narrower lead means experts are paid less*, as a statement about every case (`lead_narrows_pay_rises`). *A wider lead means experts are paid more* (`lead_widens_pay_falls`). *As long as experts stay ahead their pay is safe*: under a fixed budget in the door case it falls with the first newcomer, whatever the lead (`fixed_budget_door`).
- *Only tested:* how research spending responds to cheaper results, how many newcomers come, what the lead on the steps left is, and whether newcomers are paid from the same budget. The first has one measurement, for firms. The second can be counted for one group. The third has none.

## The best-case conclusion

If every step works, the write-up can say what the fall from 16 to 4 does and does not do to a research career. It does not lower anyone's pay by itself. It changes the exchange rate: each newcomer who comes in counts as 1/4.5 of an expert where 1/16 was the old rate. Under a fixed budget, the number of newcomers per expert that the pay premium of a doctorate can absorb, before the training stops repaying, is the lead times the margin (`tolerable_newcomers`). So it is 3.6 times smaller at a lead of 4.5 than it would be at 16.1. With two published numbers, no discounting and no pay in training, that is about 1.1 newcomers per expert where it would have been about 4.1: a training of 5.7 years [SED24] in a career of 40, which is our assumption, gives b = 1.17 by `breakEven_undiscounted`, the premium is 2,307/1,578 = 1.46 [BLSEducationPays26], and the margin is 0.25.

What would then decide a researcher's living is not the AI. It is two choices of those who pay for research: whether more is spent when results get cheaper, and who may be paid from the same budget. A funder that holds its budget fixed and opens it to everyone turns an equalizing AI into a pay cut for the trained. A funder whose spending grows faster than results get cheaper turns the same AI into a raise for both.

## The closest published work, and what this adds

- **Claim 1.** The closest is [AutorThompson25], already used in `paper.md`: "automation that decreases expertise requirements reduces wages but permits the entry of less expert workers". That is the direction of our door case, for occupations. [Bessen17] has the rule that a faster technology adds jobs in an industry when "demand is elastic", with one kind of worker. Our room is that rule for a field of researchers. [Goolsbee98] has pay as a budget over researchers whose number is slow to change: "a significant fraction of the increased spending goes directly into higher wages". Ours is the reverse case, more researchers for the same money. [AgrawalMcHaleOettl26] model AI in science with two kinds of scientist, and by their abstract they study how much is produced, not what either kind is paid. [MyersContests24] models research grants as a contest. What we add is small and exact: the pay factor for two kinds of researcher, with the lead of `paper.md` as the exchange rate, the fact that the lead before drops out in the door case, and all of it checked in Lean. We did not find that factor stated, and we may have missed it.
- **Claims 2 and 3.** The closest is a study of whether a doctorate repays against a master's degree in the United Kingdom, which reports "a cost-benefit analysis over a life course showing that such a premium is overall modest" [MariniHenseke23]. We add the break-even as a condition on the lead and on the number of newcomers, with US tables.
- **Claim 4.** The closest are the discovery papers themselves and the test of AI agents on astrophysics papers [ReplicationBench25]. We add only the reading through the model.

What we searched: thirty-three web searches on 8 December 2026, listed word for word in `records/searches-economics.md` with what each looked for. Three looked for the closest published work on what AI does to researchers' pay, and one of those asked for a model in which less skilled entrants share a fixed research budget with incumbents and turned up none. We then read the papers these turned up, or their abstracts, as noted in `sources/ledger.md`. This is not a systematic review.

## The riskiest step, and the fallback

The theorems are proved, so the model is not the risk. The riskiest step is the estimate of claim 3: whether public tables give a margin that keeps its sign across reasonable choices of discount rate and trainee pay, and whether the entrants of 2026 can be counted. Its smallest version is one premium, one training time, the four margins of prediction D1, and two database queries. It runs after `analysis/plan-economics.md` is committed and before any later chunk is written. One thing weakens the order: the tables of pay and training time were read while the sources were being collected, after the predictions were committed and before the analysis plan was written. The analysis plan says so, and the database counts for 2026 were not looked at.

If it fails, the write-up falls back to claims 1, 2 and 4. The headline stays the theorem. The pay factor is then shown as a table of scenarios only, and the threshold of claim 3 as a formula whose inputs public data do not pin down.

## Predictions so far

`records/predictions-economics.md` was committed before any search, query or proof of this round. Its eight statements about the model, E1 to E8, are all proved. E4 needed one more hypothesis for its second sentence, that the AI makes the expert faster (`expert_pay_rises_alone_iff`), and its formula is proved in the predicted form in `pay_factor_two_parts`. The predictions about sources, data and the worked example are scored in the last chunk, with the misses kept. One miss is already known: we predicted that the payroll study would report a fall of about 13% in the employment of young workers in exposed occupations, and the version now current reports 19% [Canaries26].

## Chunks, and how the twelve parts map to them

| Chunk | Holds | Parts of the write-up | Words |
| --- | --- | --- | --- |
| `e01-pay` | Terms, the pay theorems, the two pairs in pay, the first figure | 4, first third | 1,100 |
| `e02-estimate` | Training and the margin from US tables, the entrants so far, how spending responds, the table of scenarios | 4, second third | 1,000 |
| `e03-example` | The worked example on early galaxies that stopped forming stars | 4, last third | 800 |
| `e04-breaks` | Attempts to break it, where it fails, what it explains and retires | 6, 7, 8 | 1,200 |
| `e05-frame` | Title, abstract, claims ledger, predictions, decision log, standing prediction, accountability, reproduction | 1, 2, 3, 5, 9, 10, 11, 12 | 1,500 |

The order is the order of the table. The write-up is then assembled as `economics.md` and reviewed cold. The word counts add to 5,600. Budget: at most 6,000 words for parts 1 to 12, of which the abstract has four sentences and at most 150 words, the claims ledger three to five rows with at most 60 words a cell, and the decision log at most 300 words. The full table of steps of the worked example, the tables behind the margin and the complete prediction record go in an appendix.

Part 4 needs a first figure that carries the headline claim alone. It will show the expert's pay factor against the newcomers per expert for the first pair, one curve for each of three elasticities, with the band below which a doctorate stops repaying.

## What could sink it

- Researchers are mostly paid salaries, not a price per result. Where pay is slow to move, the pay factor describes a pressure that lands first on hiring, as [Canaries26] finds for other occupations.
- Most people outside institutions are not paid for research at all, and most grants are closed to them. A count of their articles measures the door and not the dilution of anyone's pay.
- The premium compares everyone who holds a degree. It is not what a doctorate adds to one person's pay.
- Every time of the newcomer in the worked example is an assumption.
- No person outside this loop has tested any of it.
