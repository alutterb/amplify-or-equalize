# Where newcomers were shut out, a narrower lead cuts an expert's pay only through entrants

*Written by an AI model and reviewed by a second AI model, on a question set by the author. No person has checked it. The part on accountability says who did what. It builds on the first write-up, `paper.md`.*

## Abstract

In a Lean-checked model with one price per result, an expert's lead over a newcomer is an exchange rate, not a wage: pay is buyers' spending divided by the field's size in experts, so under a fixed budget with newcomers shut out, an invented fall from 16.1 to 4.5 cuts pay only through entrants and divides by 3.6 how many a career absorbs. Six of eight advance model predictions held as stated, as did the data thresholds: on US medians a doctorate pays 1.46 times a bachelor's against a break-even of 1.08 to 1.29 on assumed career terms, and counted entrants publish under 1% as many articles as universities. With assumptions dropped, a discount on newcomers' results softens the cut, a closed budget removes it, a priced AI cuts pay by itself. Salaries are not prices, the astronomy example's newcomer times are assumed, and no person has tested the claims.

## Claims ledger

Claim 4 is reworded from the plan's (`chunks/e00-plan.md`) to what the three scenarios gave. The *lead* is the expert's output over the newcomer's, L1 its value with the AI, and n the newcomers per expert. ε is how many percent more results buyers take when results get 1% cheaper. The *crowding* is the field's size counted in experts, after over before. The *break-even premium* is the pay ratio at which training just repays, and the *margin* is the actual premium over it, minus one.

| # | Claim | Evidence | What would show it false | Status |
| --- | --- | --- | --- | --- |
| 1 | At one price, with demand of one positive elasticity ε, an expert's pay changes by the factor (room ÷ crowding)^(1/ε). The room is the expert's own speed-up to the power ε − 1. With newcomers who could not contribute before and the same number of experts, the crowding is 1 + n/L1. The lead's direction does not fix that of pay. | Figure 1. `pay_factor`, `expert_pay_change_door`, `expert_pay_rises_iff_door`, `lead_narrows_pay_rises`, `lead_widens_pay_falls`. Six assumptions are dropped under *Attempts to break it*. | Data cannot refute a proof, only its use: a field with one price per result and a measured speed-up, ε, n and L1, whose experts' pay moved the other way. | Supported. Proved in Lean, not tested on any field. |
| 2 | Against research without the training, at one positive price and with an instant AI, a career repays its training exactly when the lead on the steps left is at least the break-even premium. For a US doctorate that premium is 1.08 to 1.29, far below the invented pair's 4.5. | `training_repays_with_ai_iff`, [SED24], and the break-even premiums in the notebook. | A break-even premium above 4.5 from the measured training time, in any of the four combinations. None is. | Supported in the model. The career's length, the discount rate and the trainee's pay are assumed. |
| 3 | At one price, with an outside job's pay unchanged, a fixed budget, the same experts, an instant AI and newcomers shut out before it, a career repays exactly while newcomers per expert are at most the lead on the steps left times the margin, 0.13 to 0.35 on US medians. Counted entrants publish under 1% as many articles as universities. | The table of margins. `career_repays_fixed_budget_door_zero_iff`, [BLSEducationPays26], [SED24], [NSCG23], and the counts of 8 December 2026. | A missed threshold of D1 or D3, as registered; neither was. Or research spending shown to rise when results get cheaper, making the fixed budget too dark a case. | Partial. The theorem is proved. The premium compares medians, and the count is of one label people choose for themselves. |
| 4 | For the author's open problem the researcher's times rest on published dates and three assumptions, and every newcomer time is assumed. With an instant AI that leaves posing and checking, the lead narrows to 5, stays at 10 or widens to 20 in three scenarios that no measurement tells apart. | The table of the worked example. `galaxy_scenarios`, `lead_narrows_iff`, [Carnall23], [Glazebrook24], [deGraaff25], [Weibel25], [vonHippel15]. | A measured time of a newcomer on any step would replace a scenario. An AI shown to check such a result with no person would move checking into the steps taken. | Unsupported as an estimate. It is an illustration with one side grounded. |

## The finding

### The difficulty

The author asked what a fall in an expert's lead from 16 to 4 does to a researcher's living. Our issue was that a lead is a ratio between two people and a living is an amount of money, and the first does not contain the second.

The two numbers come from `paper.md`. There a *result*, a paper or a proof, costs a person time on the steps an AI takes over and on the steps it leaves. A person's *output* is results per unit of time, and the *lead* of one person over another is the ratio of their outputs. In its first pair, which is invented, an expert needs 6 months on the AI's steps and 2 on the rest, a newcomer 120 and 9, and the expert produces 16.1 times as much. With an AI that takes no time the lead is 4.5 (`example_numbers`). Nothing in those numbers says what either is paid.

### The key insight

The key insight was that a lead is an exchange rate and not a wage. It says how many newcomers add up to one expert: 16.1 before the AI and 4.5 with it. What an expert is paid depends on that rate only through how many newcomers there are to exchange, and on what the buyers of results spend.

To say that exactly we need one assumption: results are interchangeable, and each sells for the same price whoever made it. A person's *pay* is then the price times their output, and the expert's pay over the newcomer's is the lead, at any positive price (`pay_ratio_at_one_price`).

The level of pay comes from the buyers, who are funders and employers. The simplest case is a *fixed budget*: they spend a set amount whatever the price, so the price is the budget divided by the number of results. Count the field in *expert-equivalents*, its experts plus its newcomers divided by the lead (`expertEquivalents`). The field produces what that many experts would (`results_eq`), and each expert is paid the budget divided by that number (`pay_eq`), so pay moves only when that number moves (`fixed_budget_pay_unchanged_iff`).

### A fixed budget

In the first pair the newcomer could not contribute before the AI. `paper.md` calls this the *door*: a person contributes when one result fits in the time they have. With 24 months to give, the newcomer's 129 did not fit and the 9 do (`example_numbers`). Suppose n newcomers per expert come through, and the number of experts stays the same. Each newcomer counts as 1/4.5 of an expert, the field is 1 + n/4.5 times its old size, and each expert is paid 1/(1 + n/4.5) of what they were (`fixed_budget_door`). One newcomer per expert makes that 9/11, a cut of 18%. With 4.5 per expert the pay halves (`example_fixed_budget`).

Two things are absent from that factor. One is the lead before the AI: the newcomers were outside, and their old rate never applied. The other is the expert's own speed-up, 4 times here (`example_speedup`): the experts produce four times as much, the price falls to a quarter, and the two cancel.

The fall from 16.1 to 4.5 cuts no one's pay by itself: with no newcomer the factor is 1. It sets the rate at which newcomers count against the budget: each is paid 1/4.5 of an expert's pay, where at the old lead it would have been 1/16.1 (`pay_ratio_eq_lead`).

### When spending responds

Buyers may instead respond to the price, with a positive *elasticity* ε: at price p they want A × p^(−ε) results, so when results get 1% cheaper they take about ε% more. At ε = 1 spending does not change, which is the fixed budget (`payAt_one`). Above 1 they spend more when results get cheaper (`spending_rises_iff`), below 1 less (`spending_falls_iff`).

Now the speed-up no longer cancels. Experts who are g times as fast make results cheaper, and a field of experts alone can then carry g^(ε−1) times as many of them at the old pay (`room_at_unchanged_pay`). Call that the *room*; for experts the AI makes faster it is above 1 exactly when ε is (`room_gt_one_iff`). Call the field's size in expert-equivalents with the AI over its size before the *crowding*. The expert's pay is multiplied by

(room ÷ crowding)^(1/ε)

(`pay_factor`). In the door case with the number of experts unchanged, the crowding is 1 + n/L1, where L1 is the lead with the AI (`expert_pay_change_door`), and the pay rises exactly when the room is larger than the crowding (`expert_pay_rises_iff_door`).

For the first pair g is 4. With ε = 2 the room is 4: with no newcomer each expert sells four times the results at half the price and is paid twice as much, and it takes 13.5 newcomers per expert to bring the pay back (`example_elastic`). With ε = 1/2 the room is 1/2, and the pay falls to a quarter with no newcomer at all (`example_inelastic`).

![An expert's pay with the AI over pay before, against newcomers per expert, for three ways buyers respond.](analysis/figures/e1-pay.png)

*Figure 1. The first pair's expert: pay with the AI over pay before, against newcomers per expert through the door. Coloured curves: the lead falls from 16.1 to 4.5. Dotted curve: the same newcomers at the old lead. The pair is invented, and Lean checks the factors named in the text. The grey band and the two dots, from US pay tables, mark where a doctorate stops repaying.*

So the same fall in the lead goes with a raise, with no change, or with a cut. Nor does the lead's direction settle anything: there are numbers where the lead narrows and the expert's pay rises (`lead_narrows_pay_rises`), and numbers where it widens and the pay falls, because the AI that widened it also let the newcomer through the door (`lead_widens_pay_falls`). The lead tells the direction of pay in one case, which the appendix works through for the second pair of `paper.md`: a fixed budget with the same people in the field before and after, newcomers among them (`fixed_budget_pay_falls_iff_lead_narrows`).

### Where the line is

The author also asked whether being a researcher stays viable. A pay cut of a tenth does not end a profession, so our issue was where to put the line.

The key insight was that a research career is bought with years of training at low pay, so the line is where the training stops repaying. We call the career *viable* when a life that trains first is worth at least as much in pay as the same years without the training. The test counts money only: by one study of job offers "scientists do indeed pay to be scientists" [Stern04], so people will choose research some way past it.

Training repays exactly when the trained pay is at least b times the untrained pay, for a number b that we call the *break-even premium* (`training_repays_iff`; the appendix has its formula). With no discounting and no pay in training, b is the length of the career over its working years (`breakEven_undiscounted`). The median US doctorate takes 5.7 years from the start of the doctoral program [SED24]. We assume a career of 40 years including them, a discount rate of 0 or 3% a year, and a trainee paid nothing or half the untrained pay. The four combinations give b between 1.08 and 1.29.

One alternative is the newcomer's route: do the research untrained. Both then sell results at one price, so trained pay over untrained pay is the lead. With an AI that takes no time, training repays exactly when the lead on the steps left is at least b, at any positive price, and so with any number of entrants (`training_repays_with_ai_iff`). A lead of 4.5 is far above 1.29, as 16.1 was, so on this test the fall changes nothing. Training would stop repaying only if, on the steps the AI left taken together, a trained person were under about 1.3 times as fast.

### Against a job outside research

The other alternative is a job that needs no doctorate, and here the level of pay matters. Say research paid π times that job before the AI, and the job's pay does not change. Under a fixed budget, with newcomers through the door and the same number of experts, the expert's pay is divided by 1 + c, where c is the newcomers' results over the experts' (`fixed_budget_door`, `crowd_is_results_ratio`). So the career repays exactly while c is at most π/b − 1 (`fixed_budget_margin`). We call that the *margin*. Counted in people, with an AI that takes no time, the newcomers per expert may be at most the lead on the steps left times the margin (`career_repays_fixed_budget_door_zero_iff`).

For π we take US medians. Full-time workers with a doctorate earned $2,307 a week in 2025 and those with a bachelor's degree $1,578, a ratio of 1.46 across everyone who holds each degree [BLSEducationPays26].

| Discount rate, trainee's share of pay | Break-even premium | Margin | Newcomers per expert absorbed at a lead of 16.1 | At a lead of 4.5 |
| --- | --- | --- | --- | --- |
| 0%, none | 1.17 | 0.25 | 4.09 | 1.14 |
| 0%, half | 1.08 | 0.35 | 5.64 | 1.57 |
| 3%, none | 1.29 | 0.13 | 2.15 | 0.60 |
| 3%, half | 1.15 | 0.28 | 4.46 | 1.25 |

That is what the fall from 16.1 to 4.5 does to viability. It leaves the margin where it was, and it divides by 3.6 the newcomers the margin can absorb: 0.60 to 1.57 for each expert, where 2.15 to 5.64 would have fit at the old lead.

If spending responds to the price, the count moves with it (`career_repays_door_iff`): with ε = 2 the first pair's career absorbs 19 to 28 newcomers per expert, and with ε = 1/2 it fails with none. The one measurement we found, for firms, reads as an ε just under 1 in the long run [BloomGriffithVanReenen02].

### How many have come in

The margin is a bound on c, and c can be counted for one visible group. `paper.md` counted, in the database OpenAlex, the articles on which an author prints *independent researcher* as the affiliation, against the articles with an author at a university. On 8 December 2026, with the year not yet over, the database held 30,886 of the first dated 2026 and 4,829,234 of the second. That makes c 0.0064, up from 0.0030 for 2025. If every one of those articles were paid from the experts' budget at the experts' price, an expert's pay would be 0.6% lower (`fixed_budget_door`). The margin is 21 to 55 times c.

The count more than doubled in a year, mostly outside journals, and in physics and astronomy 82% of the 2026 count is deposits in one repository; the appendix has those look-ups. So the count measures the door for one group and does not bound the fall in researchers' pay: it cannot show that any of these authors is paid, and it misses newcomers inside universities and under other labels. It is a record of today's tools, and cannot say what happens if the premise comes to hold, that AI models solve hard research questions. The theorems behind claims 1 to 3 hold for any split of the work, premise or not; claim 4's split depends on it.

### One open problem, step by step

The two pairs so far are invented. The author asked for a real open problem: why did some massive galaxies stop forming stars within the first two billion years after the Big Bang? It is open because the galaxies are there and the models do not make enough of them: since 2022 the James Webb Space Telescope (JWST) has confirmed several from their spectra, one "just 1.25 billion years after the Big Bang" [Carnall23], and two simulations produce too few, "by up to ∼ 2 dex" [Weller25], about a hundred times.

Our issue was that nobody has timed a newcomer on any step of that work, so the example can ground one side of the comparison and not the other.

The key insight was to take one result, a paper that tests an explanation against the spectrum of such a galaxy, split it where its output can be handed over, and ground the established researcher's side in published dates. The skill gap is then two gaps, one on the tools and one on judgment, and the AI of the premise removes the first.

The researcher's column rests on three assumptions, set out in the appendix. Four discovery papers were first posted 71, 374, at most 38 and 42 days after their observation [Carnall23] [Glazebrook24] [deGraaff25] [Weibel25], so we take 2 months from data to posted paper, split by our own choice into 1.5 for the work and 0.5 for checking. Posing the question costs what one proposal costs, 116 hours in a survey of grant proposals [vonHippel15].

With nothing measured for the newcomer, their time is the researcher's multiplied, by one multiple on the steps the AI takes and another on the steps it leaves: 20 and 5 if the tools are the barrier, 10 and 10 if even, 5 and 20 if judgment is. The three scenarios were fixed before any lead was computed from these inputs (an earlier trial used different numbers).

| Months for one paper | Researcher | Newcomer, if the tools are the barrier | If even | If judgment is the barrier |
| --- | --- | --- | --- | --- |
| Pose the question and design the observation | 0.75 | 3.75 | 7.5 | 15 |
| Reduce the spectrum, infer the history of star formation, compare with simulations, write | 1.5 | 30 | 15 | 7.5 |
| Check the answer | 0.5 | 2.5 | 5 | 10 |
| All of it, before the AI | 2.75 | 36.25 | 27.5 | 32.5 |
| What is left with the AI: posing and checking | 1.25 | 6.25 | 12.5 | 25 |
| The researcher's lead, before and with the AI | | 13.2 to 5 | 10 to 10 | 11.8 to 20 |

The second row is what the AI takes under the premise: the steps whose output can be handed over, a fourth assumption. Today that holds in part. One AI system interprets multi-band observations of galaxies with what its authors call "near-human proficiency" in reasoning about their physical scenarios [Mephisto24]. But on a test of redoing whole astrophysics papers "even the best-performing language models score under 20%" [ReplicationBench25]. We assume checking stays with the person, because the inferred history of star formation depends on an assumed prior "at early times, where spectral diagnostic power is limited" [Nanayakkara25].

Before the AI the three newcomers look alike: two to three years for a paper, and a lead of 10 to 13 for the researcher. With an AI that takes no time they come apart. The lead becomes the multiple on posing and checking (`leadAfter_zero`, `galaxy_scenarios`), and it narrows exactly when the newcomer was further behind on the tools than on the judgment (`lead_narrows_iff`).

Three things carry over to the author's question. The first is the exchange rate. On the salaries of [NSCG23], physical scientists with a doctorate earn 1.70 times those with a bachelor's degree, a margin of 0.32 to 0.57. Under a fixed budget and an AI that takes no time, with newcomers who could not contribute before, the career then absorbs 1.6 to 2.8 of them per expert if the tools are the barrier, and 6.4 to 11.4 if judgment is (`career_repays_fixed_budget_door_zero_iff`). The comparison nobody has measured moves the answer four times over. Paid at the researchers' price from the same fixed budget, with the number of experts and the bachelor's salary unchanged, a newcomer would earn at most 1.70 divided by the lead: 0.34, 0.17 or 0.085 times that salary (`pay_ratio_eq_lead`, `fixed_budget_door`). Even where the door opens to contributing, in all three scenarios it does not open to a living (`newcomer_living_iff`).

The second is that this field has a fixed budget in the literal sense: new data need telescope time, and the fourth yearly round's 8,500 hours were asked for about nine times over [JWSTCycle4TAC], in a contest open to anyone [JWSTSubmission]. The hours do not grow when papers get cheaper to write. The third is the track that needs no contest: archived data become public after 12 months by default [JWSTDataRights], and there the premise leaves choosing a question worth asking and vouching for the answer. The appendix has both tracks' rules.

The example cannot show the real lead. Every number on the newcomer's side is assumed, and the three scenarios give narrowing, no change and widening by construction. The split of the researcher's two months is assumed too, and the four papers were written in a race: on the older Hubble Space Telescope "a first publication appears within 1.5 yr for 50% of observing programs" [MASTImpact25]. One paper is not an answer to the problem, which will take many results and better simulations. And by the test quoted above the premise did not hold in this field in late 2025.

## Predictions registered in advance

`records/predictions-economics.md` was committed on 8 December 2026 at 17:35 UTC (58c6ff9), before any search, query or proof of this round, with the ranges of D1 to D3. `analysis/plan-economics.md` fixed their formulas and queries, and D2's test by occupation, at 18:32 (2656bd9), after the pay tables were opened and before any analysis code or new query. The appendix has every outcome, and three predictions about the loop itself.

| Prediction | Threshold | Outcome |
| --- | --- | --- |
| E1 to E8: eight statements of the pay model can be proved | as stated | Six held as stated, E3's bound read for a narrowing lead. E4 and E6 needed one more hypothesis, that the AI makes the expert faster. |
| B1 to B11 and G1 to G6: what the tables and papers would say, recalled before they were opened | as stated | Thirteen held. B6 missed: a fall in young workers' employment recalled as 13% is 19% in the version we read [Canaries26]. B9's first part missed as worded. B8's size and B11's count were not checked. |
| D1: the margin over a bachelor's degree | 0.05 to 0.45 | Held, 0.13 to 0.35. |
| D2: a negative margin in at least one field | one | Held, for kinds of occupation: social scientists. |
| D3: independent articles of 2026 per 1,000 university articles | 5 to 9 | Held, 6.4. The writer already knew a part of that count. |
| G7: the lead on the steps left exceeds 4.5 in the central case | above 4.5 | Not a test: the multiples are ours, so it holds by construction. Its second part, on a hobbyist's budget, was not assessed. |

## Attempts to break it

Every test here was run inside this loop, by the AI that wrote the proofs and the analysis, and a second AI model reviewed each section in a separate process. No person outside the loop has tested any claim.

### The theorem: each assumption dropped

The headline theorem, `expert_pay_change_door`, rests on six assumptions beyond signs such as a positive ε. We dropped each one in Lean, and each is needed.

- *Every result sells for one price.* If a newcomer's result sells for a share q of an expert's, the crowding under a fixed budget is 1 + q × n/L1 (`fixed_budget_door_discount`): for q below 1, with any newcomers, the expert is paid more than at one price (`discount_softens`).
- *The newcomers' results count toward what the buyers wanted.* A budget open to the experts only pays each of them the budget over their number, whatever anyone outside produces (`pay_ring_fenced`). Results given away still count: where buyers want a quantity of results, the experts' sell at the price they would have had with the newcomers paid (`free_results_clear`).
- *The AI costs nothing.* If each result costs its maker something in AI services, an expert's pay falls under a fixed budget with no newcomer at all (`ai_price_lowers_pay`). The AI seller's share of each result's price comes off the expert's pay (`netPay_share`), and on the US medians, under a fixed budget with no newcomer, a share of 12% to 26% uses up the whole margin (`career_repays_iff`).
- *Demand has one elasticity at every price.* With a straight-line demand the same fourfold speed-up, with no newcomers, leaves pay unchanged in one market and multiplies it by 2.5 in a larger one (`line_demand_depends_on_size`).
- *The number of experts stays the same.* Needed only for the form 1 + n/L1: with a different number after, the crowding is still the field's size after over before (`pay_factor`). If more people train where pay rises, they fill the room, which is then a number of jobs and not a raise (`room_at_unchanged_pay`).
- *The newcomers were outside before.* If they were already in, the lead before comes back: the factor under a fixed budget is (1 + n/L0)/(1 + n/L1) (`fixed_budget_both_in`), 0.87 for the first pair with one newcomer per expert, where the door case gave 0.82.

The theorem holds for a machine that takes any time; claims 2 and 3 use the lead on the steps left, which does need an AI that takes no time (`machine_time_can_reverse`, from `paper.md`). We did not drop the assumption of two kinds of people: with newcomers of many speeds the field's size is a sum over them, which is not in Lean. Claim 3 also assumes that the outside job pays what it did: with that pay up by a tenth, the four margins run from 0.03 to 0.23 (`career_repays_outside_iff`).

### The estimate: its soft inputs

The premium is not what a doctorate adds: it compares everyone who holds each degree, and people who take doctorates would differ in pay without them. A study for the United Kingdom finds the premium over a master's degree modest over a life course [MariniHenseke23], and our comparison with master's degree holders gives margins from −0.05 to 0.14, a lower bound. Nor is the alternative the median bachelor's job. Within science and engineering occupations taken together, doctorate holders earn 1.18 times bachelor's degree holders, and the four margins run from −0.09 to 0.09 [NSCG23]: against that alternative the doctorate about breaks even in money before any newcomer arrives (the appendix has each kind of occupation). And the count cannot say that the AI let the entrants in: `paper.md` found the same group growing about 26% a year from 2015, before the tools.

## Where it fails

Researchers are paid salaries. A funder does not buy results at a price, and a salary need not fall when a field gets crowded. In the one study of US payrolls we read, what moved was hiring: "Adjustment is occurring through employment rather than base compensation" [Canaries26]. The pay factor is best read as pressure on the number of positions a budget supports at the old salary, and we did not model hiring.

The model's funder has two levers, the size of the budget and whose results count. The one funder whose response to AI-written applications we found, the US National Institutes of Health, used a third: it capped each applicant at six applications a year [NIHcap25]. The model has no term for how much one person may submit.

Results are not interchangeable. The model has no term for a newcomer's result that makes an expert's more valuable, and none for the hundredth paper on the same public data being worth less than the first.

The model takes the number of newcomers as given and has no time in it. Today's newcomers are tomorrow's experts, and if the steps the AI takes are the ones on which people used to learn, the model cannot say where the next experts come from.

The tables are for the United States and describe 2023 to 2025, and by the reading of `paper.md` the premise came nearest to holding after that. The search for earlier work was thirty-five web searches (`records/searches-economics.md`), with several sources read only in abstract, so an earlier statement of the lead as an exchange rate could have been missed.

## What this explains and retires

*An older result, run the other way.* When governments spend more on research, "a significant fraction of the increased spending goes directly into higher wages", because researchers' "labor supply, however, is quite inelastic" [Goolsbee98]. Ours is the mirror: more researchers, counted in experts, on the same money means less pay for each.

*The occupations result.* For occupations the direction is published: "automation that decreases expertise requirements reduces wages but permits the entry of less expert workers" [AutorThompson25]. The model gives the size for two kinds of researcher: under a fixed budget in the door case, the wage falls only when newcomers enter, and the narrower lead sets how much each entrant cuts it.

*The rule for jobs.* For one kind of worker, a faster technology adds jobs when demand is elastic [Bessen17]. The room is that rule, and the crowding is what a second, slower kind adds.

*The newcomer's side.* In the case of claim 3, with a budget the experts alone shared before, a newcomer earns at least the outside job's pay exactly when the lead with the AI plus the newcomers per expert is at most the premium (`newcomer_living_iff`). For the first pair and the US premium of 1.46 that never holds: research pays a newcomer at most 1.46/4.5 of the outside job, about a third (`fixed_budget_door`, `pay_ratio_at_one_price`), and under a tenth at the old lead (`pay_ring_fenced`, `example_numbers`). The fall opens the door to contributing and not to a living.

What it retires is the reading of the lead as a wage. *The lead fell from 16 to 4, so expertise is worth a quarter* confuses a ratio with a level: under a fixed budget with no newcomer the fall cuts nothing (`fixed_budget_door`). *AI makes researchers more productive, so they will be paid more* holds, in the door case with the number of experts unchanged, only where buyers spend more when results get cheaper and entry fills less than the room (`expert_pay_rises_iff_door`). *If AI amplifies experts, experts are safe* fails too, since the lead can widen while the expert's pay falls (`lead_widens_pay_falls`).

What stays open is every input of the pay theorem. How spending responds has one measurement, for firms and a tax credit, read in abstract: a 10% fall in the cost of R&D brings just over a 1% rise in its level in the short run and just under 10% in the long run [BloomGriffithVanReenen02]. Reading the cost as the price of a result and the level as the amount bought, ε is near 0.1 at first and just under 1 in the long run. Nothing measures it for public funders, or for a fall in cost caused by AI. How many newcomers come can be counted for one group. The lead on the steps left has no measurement. Whether funders count the newcomers' results is a choice.

In the model, what decides a researcher's living is not the AI alone. It is also two choices of the people who pay for research: whether to spend more when results get cheaper, and whose results to count.

## Decision log

Times are UTC on 8 December 2026.

- **17:35 (58c6ff9).** Predictions committed. The first idea was already the exchange rate.
- **By 18:26 (82a1752).** E4 was false as stated: an expert the AI does not speed up gains nothing from elastic demand. The hypothesis went into Lean, and E6's at 18:35 (4d88510), after the plan's first review, committed at 18:38, asked for it.
- **By 18:26 (446573a).** [Goolsbee98] has pay as a budget over a slow-moving number of researchers, and [AgrawalMcHaleOettl26] has two kinds of scientist. Neither has the lead as an exchange rate, which we claim as new.
- **As the round started.** The author added the open problem in astronomy, which became a section.
- **18:32 to 18:38 (2656bd9 to c4a0ab8).** The analysis plan, the code, then the riskiest step: D1 and D3 held, so no fallback was needed.
- **18:38 (d12e6de).** The reviewer scored the plan 84 and marked three points wrong. One was that claims 2 and 3 had lost hypotheses, so each claim got one theorem that states them all. The revision passed at 94.
- **18:45 to 18:47 (644c6db, d6cccfe).** Physics and astronomy stood at 40 per 1,000. Three look-ups added by amendment showed most of that to be deposits in one repository, which ended any reading of that field's count as crowding.
- **19:20 (ec17138).** The reviewer scored the estimate 85. One sentence had the count bounding the fall in pay, which is backwards, and one read a cap on applications as a limit on entry. The revision passed at 96.
- **19:20 (1a8573d).** The newcomer's own pay was missing; an amendment added one theorem and one check.
- **Assembly.** The sections ran 737 words over the cap, so detail went to the appendix. A second forecast, on the pay premium, was dropped: its range was not set against earlier years.

## Standing prediction

The researcher model drafted this forecast, and the author has not committed to it.

*Entrants (draft).* On 1 December 2027, run the queries e2_independent_journal_field_2026 and e2_university_journal_field_2026 of `analysis/queries.py` with their years extended to 2027. Independent articles in journals dated 2027 will number between 4.0 and 6.5 per 1,000 university articles in journals. Growth at the pace of 2015 to 2022, 26% a year, gives 4.6, and 2026 stood at 3.8 on 8 December 2026 with the year not over. A value above 6.5 would mean the door to journals is opening faster than it did before the tools.

`[AUTHOR NEEDED]` The author's commitment to this forecast, or to a changed one.

Counterexamples go to the repository's issue page, https://github.com/alutterb/amplify-or-equalize/issues.

## Accountability

**The author decided** the question, the open problem of the worked example, the kinds of evidence (a small formal model checked in Lean, public data and published estimates, with a notebook), which model writes and which reviews, the pass mark of 90, and the stop after five failed revisions. After the reviews the author chose the title, the third of the researcher model's three candidates in the appendix.

**The researcher model**, Claude Fable 5.2 at maximum effort, did the rest: the predictions, the theorems and their proofs, the searches, the choice of tables and queries, the three scenarios of the worked example, the analysis, the figure and this text, its title included. It followed three procedures from the library of [Kassis26], for scientific writing, citations and figures.

**The reviewer model**, Gemini 4 Neon at xhigh effort, reached through OpenRouter and run by OpenCode, read each section and then the assembled write-up, each in a fresh session with read-only tools, and gave a score. It could run the Lean build, but not the notebook, and could not reach the web. Its reviews are in `reviews/`, one file a round, never edited. After the write-up passed, a third model, Claude Opus 5.5 at high effort, read it once without the plan, the sections or the earlier reviews, and could not run the Lean build. That advisory read is `reviews/economics-heldout.md`; its points were applied after the reviewer's last read.

**What verified each claim.** Lean checks every proof when the build runs, and `lean/Audit.lean` fails the build on an unfinished proof or an added axiom. The reviewer was given each cited theorem's exact statement, to set beside the sentence that names it. The notebook recomputes every number from the table of published inputs and the database's saved answers, and the reviewer was given its outputs. A script looks up every quoted passage in the saved text of its source.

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

## Appendix

### The three candidate titles

1. An expert's lead is an exchange rate, not a wage: what an AI that narrows it does to a researcher's living
2. Does a narrower lead make research a worse living? It depends on who shares the budget
3. Where newcomers were shut out, a narrower lead cuts an expert's pay only through entrants

The author chose the third, after the reviews. The review of chunk e05, the review of the whole write-up and the held-out read all read it under the first.

### The second pair, when no one new comes in

`paper.md` has a second pair, whose lead widens. Both need 4 months on the steps the AI takes, and they need 1 and 4 on the rest, so the lead goes from 1.6 to 4 (`example_amplifying_numbers`). Suppose both were in the field before, one newcomer per expert, under a fixed budget. The budget then only moves between them: the expert's pay rises by 30% and the newcomer's falls by 48% (`example_amplifying_pay`). In general the expert's factor is (1 + n/L0)/(1 + n/L1), with L0 the lead before (`fixed_budget_both_in`). For any positive n it is below 1 exactly when the lead narrows (`fixed_budget_pay_falls_iff_lead_narrows`), and then it is never below L1/L0 (`fixed_budget_both_in_bound`). And the newcomers together take more than half the budget exactly when there are more of them per expert than the lead (`newcomers_take_most_iff`), so 4.5 per expert now do what 16.1 would have.

### The break-even premium

Let the trainee be paid a share σ of the untrained pay, and write V_T and V_W for the value today of one unit of pay per year over the training years and over the working years that follow. Training repays exactly when the trained pay is at least b = 1 + (1 − σ) × V_T/V_W times the untrained pay (`training_repays_iff`).

### The margin against other comparisons

Against the median master's degree holder ($1,876 a week) the margin runs from −0.05 to 0.14. That is a lower bound, since it charges all 5.7 years, and part of them can be a master's degree the other person also took. Counting 7.3 years of training, the median from the start of graduate school, turns the first row's 0.25 into 0.20, and a career of 35 or 45 years in place of 40 turns it into 0.22 or 0.28. And it differs by occupation. A second survey puts doctorate holders at 1.7 times bachelor's degree holders among life scientists and among physical scientists, with margins from 0.32 to 0.59. Among computer and mathematical scientists the ratio is 1.33 and the margins run from 0.03 to 0.23. Among social scientists it is 1.03, and the margin is negative in all four rows [NSCG23].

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

Of the 4,847 independent articles of 2026 in physics and astronomy, 3,981 are in the repository Zenodo and 158 in the repository PhilPapers. No journal has more than 40. Across all fields, 71% of the rise from 2025 to 2026 is outside journals. We saw the jump first in the split by field, and added the three look-ups behind these figures to see what the articles are (the second amendment of `analysis/plan-economics.md`). The count cannot show whether a funder would count a deposit as a result.

### The researcher's column: three assumptions

Four discovery papers were first posted 71, 374, at most 38 and 42 days after their observation [Carnall23] [Glazebrook24] [deGraaff25] [Weibel25]. We take 2 months from data to posted paper, and let a team's calendar time stand for its lead author's working time (A1). No source splits those months, so 1.5 for the work and 0.5 for checking is our choice (A2). Posing the question costs what writing one proposal costs, 116 hours for the lead author in a survey of grant proposals [vonHippel15]. At 160 hours a month that is 0.725 months, and we take 0.75 (A3).

### The contest for telescope time, and the archive

The fourth yearly round of JWST had 8,500 hours, asked for about nine times over, and accepted one proposal in 8.6 [JWSTCycle4TAC]. The contest is open: "Investigators of any nationality or affiliation may submit" [JWSTSubmission]. Panels rank the proposals before they see who wrote them, "with the exception of a team expertise review for the highest-ranked proposals after ranking has been completed" [JWSTSelection]. If a proposal costs its lead author the 116 hours of a grant proposal [vonHippel15], the 8.6 written for each one accepted cost about 1,000 hours. So a newcomer's proposal competes for the same hours.

The other track is the archive. By default a program's data become public 12 months after they are archived, and the largest programs' at once [JWSTDataRights]. Reduced spectra from JWST's public programs are already published, by people [DJA]. About a third of the papers using JWST data already come from people other than the team that won the time [MASTImpact25]. On that track the premise hands the AI everything between the archive and the manuscript.

### The model predictions and their theorems

E1 is `pay_ratio_at_one_price`, and `pay_ratio_eq_lead` under a fixed budget. E2 is `fixed_budget_door`. E3 is `fixed_budget_both_in`, `fixed_budget_pay_falls_iff_lead_narrows`, `fixed_budget_both_in_bound`, whose bound is for a lead that narrows, and, for the newcomer, `newcomer_fixed_budget_both_in`. E4 is `expert_pay_change_door` with `pay_factor_two_parts`. Its sentence about no newcomers holds as `expert_pay_rises_alone_iff`, for an expert the AI makes faster, and its sentence about ε = 1 is `payAt_one`. E5 is `lead_narrows_pay_rises` and `lead_widens_pay_falls`. E6 is `room_at_unchanged_pay`, with `room_gt_one_iff` under the same added hypothesis. E7 is `training_repays_iff`, `breakEven_undiscounted` and `training_repays_in_research_iff`. E8 is `career_repays_fixed_budget_door_iff`.

### The predictions about sources, one by one

| Prediction | Outcome |
| --- | --- |
| B1: doctorate over bachelor's median weekly earnings between 1.35 and 1.55 | Held, 1.46 [BLSEducationPays26]. |
| B2: median years from the start of a doctoral program, science and engineering, between 5.5 and 6.5 | Held, 5.6 [SED24]. |
| B3: the long-run response of business research spending to its cost is near 1 and the short-run response well below | Held for [BloomGriffithVanReenen02], read in abstract. The second paper named was not opened. |
| B4: when governments spend more on research, a large part goes into researchers' pay | Held [Goolsbee98], read in abstract. |
| B5: no measurable effect of chatbots on earnings or hours, with effects above about 1% ruled out | Held [HumlumVestergaard25]. |
| B6: employment of workers aged 22 to 25 in the occupations most exposed to AI fell by about 13% | Missed. The version we read says 19% [Canaries26]. |
| B7: about 18 times as many researchers for the same progress in chips | Held [BloomJones20]. |
| B8: scientists accept about a quarter less pay for jobs that let them do science | The direction held [Stern04], read in abstract. The size was not checked. |
| B9: we find a paper of 2025 or 2026 on what AI does to scientists' pay or employment, and none with the lead as an exchange rate | The first missed as worded: [AgrawalMcHaleOettl26] is, by its abstract, about how much is produced. The second held over thirty-five searches. |
| B10: no published measurement of how a researcher's time on one result divides among posing, solving and checking | Held. None was found, and [Myers26] measures whole activities. |
| B11: 1.15 to 1.35 million US doctorate holders in science, engineering and health, with a median salary of $115,000 to $140,000 | The salary held, $137,000 [SDR23]. The count was not checked. |
| G1: under a year from observation to paper in at least three papers | Held: 71, at most 38 and 42 days [Carnall23] [deGraaff25] [Weibel25]. |
| G2: no published time of a newcomer on any step | Held. None was found in two searches aimed at it. |
| G3: AI agents succeed on well under half of a test of redoing astrophysics papers | Held, under 20% [ReplicationBench25]. |
| G4: the telescope's data become public after at most 12 months | Held [JWSTDataRights]. |
| G5: most simulations produce too few such galaxies | Held for the two simulations of [Weller25]. |
| G6: about 116 hours to write one grant proposal | Held [vonHippel15]. The writer recalled the number. |

### Predictions about the loop itself

From `records/predictions-economics.md`, like the others, as they stood when this write-up went to its own review.

| Prediction | Threshold | Outcome |
| --- | --- | --- |
| C1: the reviewer marks as wrong a sentence that says more than the theorem or source behind it | at least once | Held, in the first review of the plan and again in the first review of the estimate. |
| C2: every chunk passes within three review rounds | three | Held for the six sections. The plan and the estimate passed in two rounds, the other four in one. |
| C3: the reviewer's credit runs out at least once before the write-up is reviewed | it does | Missed. It lasted through the six sections. |

### Fetching the data afresh

The saved answers are the record the notebook reads, and a query whose answer is saved is not sent again. To ask the database again, delete the files of `analysis/data/raw/` whose names start with e1 or e2, then run `python3 analysis/openalex.py run economics` and `python3 analysis/openalex.py run e2_independent_journal_field_2026 e2_university_journal_field_2026 e2_independent_physics_source_2026`. The seven queries cost 43 credits, well inside what the database allows in a day without a key. The database keeps taking in records, so fresh counts will differ from those of 8 December 2026.

## Sources

Each entry is in `sources/ledger.md` with its link, how much of it was read and the exact words relied on.

- **[SED24]** National Center for Science and Engineering Statistics. Survey of Earned Doctorates 2024 (NSF 25-349), Table 1-12, "Median years to research doctorate, by trend broad field of doctorate: Selected years, 1974–2024". https://ncses.nsf.gov/pubs/nsf25349/assets/data-tables/tables/nsf25349-tab001-012.pdf
- **[BLSEducationPays26]** US Bureau of Labor Statistics. "Education pays", Table 5.1, "Unemployment rates and earnings by educational attainment, 2025", last modified 1 September 2026. https://www.bls.gov/emp/tables/unemployment-earnings-education.htm
- **[NSCG23]** National Center for Science and Engineering Statistics. National Survey of College Graduates 2023 (NSF 25-322), Table 4-1, "Median annual salary of full-time employed college graduates, by major occupation, age, level of highest degree, and sex: 2023". https://ncses.nsf.gov/pubs/nsf25322/assets/data-tables/tables/nsf25322-tab004-001.pdf
- **[Carnall23]** A. C. Carnall and twelve others. "A massive quiescent galaxy at redshift 4.658." Nature, 2023. https://doi.org/10.1038/s41586-023-06158-6 (copy read: https://arxiv.org/abs/2301.11413v2)
- **[Glazebrook24]** Karl Glazebrook and seventeen others. "A massive galaxy that formed its stars at z ∼ 11." Nature, 2024. https://doi.org/10.1038/s41586-024-07191-9 (copy read: https://arxiv.org/abs/2308.05606v3)
- **[deGraaff25]** Anna de Graaff and twenty-four others. "Efficient formation of a massive quiescent galaxy at redshift 4.9." arXiv:2404.05683v3, 1 October 2024. https://arxiv.org/abs/2404.05683
- **[Weibel25]** Andrea Weibel and twenty-eight others. "RUBIES Reveals a Massive Quiescent Galaxy at z=7.3." arXiv:2409.03829v2, 25 February 2025 (accepted by The Astrophysical Journal). https://arxiv.org/abs/2409.03829
- **[vonHippel15]** Ted von Hippel and Courtney von Hippel. "To Apply or Not to Apply: A Survey Analysis of Grant Writing Costs and Benefits." PLOS ONE, 4 March 2015. https://doi.org/10.1371/journal.pone.0118494 (copy read: https://arxiv.org/abs/1503.04201)
- **[Stern04]** Scott Stern. "Do Scientists Pay to Be Scientists?" Management Science 50(6):835–853, 2004. https://doi.org/10.1287/mnsc.1040.0241 (page read: https://ideas.repec.org/a/inm/ormnsc/v50y2004i6p835-853.html)
- **[BloomGriffithVanReenen02]** Nick Bloom, Rachel Griffith and John Van Reenen. "Do R&D tax credits work? Evidence from a panel of countries 1979–1997." Journal of Public Economics 85(1):1–31, 2002. https://ideas.repec.org/a/eee/pubeco/v85y2002i1p1-31.html
- **[Weller25]** Emma Jane Weller, Fabio Pacucci, Yueying Ni, Lars Hernquist and Minjung Park. "Discrepancies Between JWST Observations and Simulations of Quenched Massive Galaxies at $z > 3$: A Comparative Study With IllustrisTNG and ASTRID." The Astrophysical Journal 979(2), 2025. https://doi.org/10.3847/1538-4357/ada360 (copy read: https://arxiv.org/abs/2406.02664)
- **[Mephisto24]** Zechang Sun, Yuan-Sen Ting, Yaobo Liang, Nan Duan, Song Huang and Zheng Cai. "Interpreting Multi-band Galaxy Observations with Large Language Model-Based Agents." arXiv:2409.14807v2, 4 August 2025. https://arxiv.org/abs/2409.14807
- **[ReplicationBench25]** Christine Ye and twelve others. "ReplicationBench: Can AI Agents Replicate Astrophysics Research Papers?" arXiv:2510.24591v2, 23 November 2025. https://arxiv.org/abs/2510.24591
- **[Nanayakkara25]** Themiya Nanayakkara and others. "The formation histories of massive and quiescent galaxies in the 3 < z < 4.5 Universe." arXiv:2410.02076. https://arxiv.org/abs/2410.02076
- **[JWSTCycle4TAC]** Space Telescope Science Institute. "JWST Cycle 4 TAC Results." STScI Newsletter, volume 42, issue 1, 2025. https://www.stsci.edu/contents/newsletters/2025-volume-42-issue-01/jwst-cycle-4-tac-results
- **[JWSTSubmission]** Space Telescope Science Institute. "JWST Proposal Submission Policies - Cycle 4." JWST User Documentation. https://jwst-docs.stsci.edu/jwst-opportunities-and-policies/past-jwst-proposal-opportunities/jwst-call-for-proposals-for-cycle-4/jwst-proposal-submission-policies-cycle-4
- **[JWSTDataRights]** Space Telescope Science Institute. "JWST Data Rights and Duplications - Cycle 4." JWST User Documentation. https://jwst-docs.stsci.edu/jwst-opportunities-and-policies/past-jwst-proposal-opportunities/jwst-call-for-proposals-for-cycle-4/jwst-data-rights-and-duplications-cycle-4
- **[MASTImpact25]** Richard A. Shaw, Jenny L. Novacescu and thirty-two others. "The Impact of the MAST Data Archive." arXiv:2512.18101, 19 December 2025. https://arxiv.org/abs/2512.18101
- **[Canaries26]** Erik Brynjolfsson, Bharat Chandar and Ruyu Chen. "Canaries in the Coal Mine? Six Facts about the Recent Employment Effects of Artificial Intelligence." Stanford Digital Economy Lab, version of August 2026. https://digitaleconomy.stanford.edu/app/uploads/2026/08/Canaries_August2026.pdf
- **[MariniHenseke23]** G. Marini and G. Henseke. "Is a PhD worth more than a Master's in the UK labour market? The role of specialization and managerial position." Studies in Higher Education, 2023. https://doi.org/10.1080/03075079.2023.2254806 (copy read: the authors' accepted manuscript at https://discovery.ucl.ac.uk/id/eprint/10176970/)
- **[NIHcap25]** National Institutes of Health. "Supporting Fairness and Originality in NIH Research Applications." Notice NOT-OD-25-132, released 17 July 2025. https://www.grants.nih.gov/grants/guide/notice-files/NOT-OD-25-132.html
- **[Goolsbee98]** Austan Goolsbee. "Does Government R&D Policy Mainly Benefit Scientists and Engineers?" NBER Working Paper 6532, 1998 (American Economic Review 88(2):298–302). https://www.nber.org/papers/w6532 (page read: https://ideas.repec.org/p/nbr/nberwo/6532.html)
- **[AutorThompson25]** David Autor and Neil Thompson. "Expertise." Journal of the European Economic Association 23(4):1203–1271, 2025. https://doi.org/10.1093/jeea/jvaf023 (copy read: https://economics.mit.edu/sites/default/files/2026-03/Expertise.pdf)
- **[Bessen17]** James Bessen. "Automation and Jobs: When technology boosts employment." Boston University School of Law, Law & Economics Paper No. 17-09, 12 April 2017. https://www.bu.edu/law/files/2017/04/autogro.pdf
- **[AgrawalMcHaleOettl26]** Ajay K. Agrawal, John McHale and Alexander Oettl. "AI in Science." NBER Working Paper 34953, 2026. https://ideas.repec.org/p/nbr/nberwo/34953.html
- **[Kassis26]** Timothy Kassis, Vinayak Agarwal, Yuhuan He, Darshil Patel and Aubrey M. Brueckner. "Scientific Agent Skills: A Library of Procedural Knowledge for Research Agents." arXiv:2609.00065, 2026. https://arxiv.org/abs/2609.00065
- **[JWSTSelection]** Space Telescope Science Institute. "JWST Proposal Selection Procedures - Cycle 4." JWST User Documentation. https://jwst-docs.stsci.edu/jwst-opportunities-and-policies/past-jwst-proposal-opportunities/jwst-call-for-proposals-for-cycle-4/jwst-proposal-selection-procedures-cycle-4
- **[DJA]** Cosmic Dawn Center. "NIRSpec spectra", the DAWN JWST Archive. https://dawn-cph.github.io/dja/spectroscopy/nirspec
- **[HumlumVestergaard25]** Anders Humlum and Emilie Vestergaard. "Large Language Models, Small Labor Market Effects." Becker Friedman Institute Working Paper 2025-56, May 2025. https://bfi.uchicago.edu/wp-content/uploads/2025/04/BFI_WP_2025-56-3.pdf
- **[BloomJones20]** Nicholas Bloom, Charles I. Jones, John Van Reenen and Michael Webb. "Are Ideas Getting Harder to Find?" American Economic Review 110(4):1104–1144, 2020. https://doi.org/10.1257/aer.20180338 (copy read: https://web.stanford.edu/~chadj/IdeaPF.pdf)
- **[Myers26]** Kyle Myers, Wei Yang Tham, Jerry Thursby, Marie Thursby, Nina Cohodes, Karim Lakhani, Rachel Mural and Yilun Xu. "New Facts and Data about Professors and their Research." arXiv:2312.01442v1, 3 December 2023. https://arxiv.org/abs/2312.01442
- **[SDR23]** National Center for Science and Engineering Statistics. Survey of Doctorate Recipients 2023 (NSF 25-321), Table 53, "Median annual salary of U.S. residing full-time employed doctoral scientists and engineers, by field of doctorate and years since doctorate: 2023". https://ncses.nsf.gov/pubs/nsf25321/assets/data-tables/tables/nsf25321-tab053.pdf
