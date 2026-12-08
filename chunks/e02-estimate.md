# What the premium can absorb

*Chunk e02. Part 4 of the write-up, second third.*

## The difficulty

The pay factor says by how much an expert's pay moves. The author asked something further, whether being a researcher stays viable, and a pay cut of a tenth does not end a profession. Our issue was where to put the line.

## The key insight

The key insight was that a research career is bought with years of training at low pay, so the line is where the training stops repaying. We call the career *viable* when a life that trains first is worth at least as much in pay as the same years without the training. The test counts money only. By one study of job offers "scientists do indeed pay to be scientists" [Stern04], so people will go on choosing research some way past it.

Let the trainee be paid a share σ of the untrained pay, and write V_T and V_W for the value today of one unit of pay per year over the training years and over the working years that follow. Training repays exactly when the trained pay is at least b = 1 + (1 − σ) × V_T/V_W times the untrained pay (`training_repays_iff`). We call b the *break-even premium*. With no discounting and no pay in training it is the length of the career over its working years (`breakEven_undiscounted`).

The median US doctorate takes 5.7 years from the start of the doctoral program [SED24]. We assume a career of 40 years including them, a discount rate of 0 or 3% a year, and a trainee paid nothing or half the untrained pay. The four combinations give b between 1.08 and 1.29.

## Against research without the training

One alternative is the newcomer's route: do the research untrained. Both then sell results at one price, so trained pay over untrained pay is the lead. With an AI that takes no time, training repays exactly when the lead on the steps left is at least b, at any positive price and with any number of entrants (`training_repays_with_ai_iff`).

A lead of 4.5 is far above 1.29, as 16.1 was, so on this test the fall changes nothing. Training would stop repaying only if the AI left nothing but steps on which a trained person is less than about 1.3 times as fast.

## Against a job outside research

The other alternative is a job that needs no doctorate, and here the level of pay matters. Say research paid π times that job before the AI, the job's pay does not change, and the expert's pay is multiplied by ρ. The career repays exactly when π × ρ is at least b (`career_repays_iff`). Under a fixed budget, with newcomers through the door and the same number of experts, ρ is 1/(1 + c), where c is the newcomers' results over the experts' (`fixed_budget_door`, `crowd_is_results_ratio`). So the career repays exactly while c is at most π/b − 1 (`fixed_budget_margin`). We call that the *margin*. Counted in people, with an AI that takes no time, the newcomers per expert may be at most the lead on the steps left times the margin (`career_repays_fixed_budget_door_zero_iff`).

For π we take US medians. Full-time workers with a doctorate earned $2,307 a week in 2025 and those with a bachelor's degree $1,578, a ratio of 1.46 [BLSEducationPays26]. The ratio compares everyone who holds each degree, in any job. It is not what a doctorate adds to one person's pay.

| Discount rate, trainee's share of pay | Break-even premium | Margin | Newcomers per expert absorbed at a lead of 16.1 | At a lead of 4.5 |
| --- | --- | --- | --- | --- |
| 0%, none | 1.17 | 0.25 | 4.09 | 1.14 |
| 0%, half | 1.08 | 0.35 | 5.64 | 1.57 |
| 3%, none | 1.29 | 0.13 | 2.15 | 0.60 |
| 3%, half | 1.15 | 0.28 | 4.46 | 1.25 |

That is what the fall from 16.1 to 4.5 does to viability. It leaves the margin where it was, and it divides by 3.6 the newcomers the margin can absorb: 0.60 to 1.57 for each expert, where 2.15 to 5.64 would have fit at the old lead. In Figure 1, 0.60 and 1.57 are the two dots.

The margin is thin in other ways. Against the median master's degree holder ($1,876 a week) it runs from −0.05 to 0.14. That is a lower bound, since it charges all 5.7 years, and part of them can be a master's degree the other person also took. Counting 7.3 years of training, the median from the start of graduate school, turns the first row's 0.25 into 0.20. And it differs by occupation. A second survey puts doctorate holders at 1.7 times bachelor's degree holders among life scientists and among physical scientists, with margins from 0.32 to 0.59. Among computer and mathematical scientists the ratio is 1.33 and the margins run from 0.03 to 0.23. Among social scientists it is 1.03, and the margin is negative in all four rows [NSCG23].

If spending responds to the price, the count moves with it (`career_repays_door_iff`). With ε = 2 the first pair's career absorbs 19 to 28 newcomers per expert. With ε = 1/2 it fails with none.

## Which case is the real one

We found one measurement of how much research is bought when its cost changes, for firms and a tax credit: "a 10% fall in the cost of R&D stimulates just over a 1% rise in the level of R&D in the short-run, and just under a 10% rise in R&D in the long-run" [BloomGriffithVanReenen02]. We read only its abstract. Read with the cost of research as the price of a result and the level of R&D as the amount of research bought, that is ε near 0.1 at first and just under 1 in the long run, which is close to the fixed budget. Nothing measures it for public funders, or for a fall in cost caused by AI.

The one funder's response to AI-written applications that we found is a cap on applications per person. The US National Institutes of Health saw that AI tools let an applicant submit "more than 40 distinct applications in a single application submission round", and now accepts six a year from each [NIHcap25]. The rule is about the strain on review. It limits what one applicant may send in and not who may apply, and it does not speak of the budget.

Pay itself has not moved where it was measured. In Danish records for eleven occupations, chatbots had "no significant impact on earnings or recorded hours in any occupation" [HumlumVestergaard25]. In US payrolls "Adjustment is occurring through employment rather than base compensation" [Canaries26]. Neither breaks out researchers.

## How many have come in

The margin is a bound on c, and c can be counted for one visible group. `paper.md` counted, in the database OpenAlex, the articles on which an author prints *independent researcher* as the affiliation, against the articles with an author at a university. On 8 December 2026, with the year not yet over, the database held 30,886 of the first dated 2026 and 4,829,234 of the second. That makes c 0.0064, up from 0.0030 for 2025. If every one of those articles were paid from the experts' budget at the experts' price, an expert's pay would be 0.6% lower (`fixed_budget_door`). The margin is 21 to 55 times c.

The count more than doubled in a year, and most of the rise is outside journals. We saw the jump first in the split by field, and added three look-ups to see what the articles are (the second amendment of `analysis/plan-economics.md`). Counting only works in journals, c is 0.0038 (17,500 against 4,627,943), up from 0.0027. In physics and astronomy, the field of the worked example below, the full count went from 882 in 2025 to 4,847 in 2026, which is 40 per 1,000 university articles, and 82% of the 4,847 are deposits in one repository, Zenodo. In journals that field's rate is 5.8 per 1,000.

The count cannot show whether any of these authors is paid, whether a funder would count a deposit as a result, or whether the database began taking in more of that repository. It measures the door. For this one group the cut under a fixed budget is 0.6% if each of its articles sells at the experts' price, less if some are counted at a discount (`discount_softens`), and nothing if they are not paid from that budget (`pay_ring_fenced`). It does not bound the fall in researchers' pay. The count misses newcomers who work inside universities and those who print another label. And with ε below 1 the pay of experts whom the AI speeds up falls with no newcomer at all, to a quarter in the first pair at ε = 1/2 (`example_inelastic`).

The pay studies, the funder's rule and these counts are a record of today's tools. They cannot say what happens if the premise comes to hold, that AI models solve hard research questions.
