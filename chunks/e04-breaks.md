# Attempts to break it, where it fails, what it explains

*Chunk e04. Parts 6, 7 and 8 of the write-up.*

## Attempts to break it

Every test here was run inside this loop, by the AI that wrote the proofs and the analysis, and a second AI model reviewed each section in a separate process. No person outside the loop has tested any claim.

### The theorem: each assumption dropped

The headline theorem, `expert_pay_change_door`, gives the expert's pay factor as (room ÷ crowding)^(1/ε), with crowding 1 + n/L1. Beyond signs, such as a positive ε, it rests on six assumptions. We dropped each one in Lean.

- *Every result sells for one price.* Needed. If a newcomer's result sells for a share q of an expert's, the crowding under a fixed budget is 1 + q × n/L1 (`fixed_budget_door_discount`), and for q below 1, with any newcomers, the expert is paid more than at one price (`discount_softens`).
- *The newcomers' results count toward what the buyers wanted.* Needed. A budget open to the experts only pays each of them the budget over their number, whatever anyone outside produces (`pay_ring_fenced`). Results given away still count: where buyers want a quantity of results, the experts' then sell at the price they would have had with the newcomers paid (`free_results_clear`).
- *The AI costs nothing.* Needed. If each result costs its maker something in AI services, an expert's pay falls under a fixed budget with no newcomer at all (`ai_price_lowers_pay`). A seller who takes a share of each result's price takes that share of the expert's pay (`netPay_share`), and on the US medians, under a fixed budget, a share of 12% to 26% uses up the whole margin with no newcomer (`career_repays_iff`).
- *Demand has one elasticity at every price.* Needed. With a straight-line demand the same fourfold speed-up, with no newcomers, leaves pay unchanged in one market and multiplies it by 2.5 in a larger one (`line_demand_depends_on_size`). A fall in price as large as the premise implies may not have a single ε.
- *The number of experts stays the same.* Needed for the form 1 + n/L1 only. With a different number after, the crowding is still the field's size after over before (`pay_factor`). If more people train where pay rises, they fill the room, which is then a number of jobs and not a raise (`room_at_unchanged_pay`).
- *The newcomers were outside before.* Needed. If they were already in, the lead before comes back: the factor under a fixed budget is (1 + n/L0)/(1 + n/L1) (`fixed_budget_both_in`), which is 0.87 for the first pair with one newcomer per expert, where the door case gave 0.82.

The theorem holds for a machine that takes any time. Claims 2 and 3 use the lead on the steps left, and that does need an AI that takes no time (`machine_time_can_reverse`, from `paper.md`). We did not drop the assumption of two kinds of people: with newcomers of many speeds the field's size would be a sum over them, and that is not in Lean. Claim 3 also assumes that the outside job pays what it did. If the AI multiplies that pay by ω, the margin is π/(ω × b) − 1 (`career_repays_outside_iff`), and with outside pay up by a tenth the four margins run from 0.03 to 0.23.

### The estimate: one check for each soft input

*The premium is what a doctorate adds.* It is not. It compares everyone who holds each degree, and people who take doctorates would differ in pay without them. A study for the United Kingdom, against a master's degree, reports "a cost-benefit analysis over a life course showing that such a premium is overall modest" [MariniHenseke23]. Our own comparison with master's degree holders gives margins from −0.05 to 0.14, a lower bound.

*The alternative is the median job of a bachelor's degree holder.* For many who could do research it is a better-paid job than that. Within science and engineering occupations taken together, doctorate holders earn 1.18 times bachelor's degree holders, and the four margins run from −0.09 to 0.09 [NSCG23]. Against that alternative the doctorate about breaks even in money before any newcomer arrives.

*The inputs we assumed.* A career of 35 or 45 years moves the margin with no discounting and no pay in training from 0.25 to 0.22 or 0.28. Training counted from the start of graduate school moves it to 0.20.

*The entrants are people the AI let in.* The count cannot say. `paper.md` found the same group growing about 26% a year from 2015, before the tools, and 71% of the rise of 2026 is outside journals.

## Where it fails

Researchers are paid salaries. A funder does not buy results at a price, and a salary need not fall when a field gets crowded. In the one study of US payrolls we read, what moved was hiring: "Adjustment is occurring through employment rather than base compensation" [Canaries26]. The pay factor is best read as pressure on the number of positions a budget supports at the old salary. We did not model hiring.

The model's funder has two levers, the size of the budget and whose results count. The one funder whose response to AI-written applications we found, the US National Institutes of Health, used a third. Faced with applicants who sent in "more than 40 distinct applications in a single application submission round" with AI tools, it capped each at six a year [NIHcap25]. The model has no term for how much one person may submit.

Results are not interchangeable. The model has no term for a newcomer's result that makes an expert's more valuable, for example by giving experts more to check, and none for the hundredth paper on the same public data being worth less than the first.

The model takes the number of newcomers as given and has no time in it. Today's newcomers are tomorrow's experts, and if the steps the AI takes are the ones on which people used to learn, the model cannot say where the next experts come from.

The test of viability counts money, at the median. People choose research for other reasons [Stern04]. The tables are for the United States and describe 2023 to 2025, and by the reading of `paper.md` the premise came nearest to holding after that.

The search for earlier work was thirty-five web searches (`records/searches-economics.md`), and several sources were read only in abstract, as `sources/ledger.md` notes for each. An earlier statement of the lead as an exchange rate could have been missed.

## What this explains and retires

*An older result, run the other way.* When governments spend more on research, "a significant fraction of the increased spending goes directly into higher wages", because researchers' "labor supply, however, is quite inelastic" [Goolsbee98]. Ours is the mirror: more researchers, counted in experts, for the same money comes out of pay.

*The occupations result.* For occupations the direction is published: "automation that decreases expertise requirements reduces wages but permits the entry of less expert workers" [AutorThompson25]. The model gives the size for two kinds of researcher. Under a fixed budget in the door case, the wage falls only when newcomers enter, with the narrower lead setting how much each entrant cuts it, and not from the narrower lead alone.

*The rule for jobs.* For one kind of worker, a faster technology adds jobs when demand is elastic [Bessen17]. The room is that rule, and the crowding is what a second, slower kind of worker adds.

*The newcomer's side.* At one price a newcomer is paid the expert's pay divided by the lead (`pay_ratio_at_one_price`). Take the case of claim 3: a fixed budget that the experts alone shared before, the same number of experts, and an outside job whose pay does not change. A newcomer then earns at least the outside job's pay exactly when the lead with the AI plus the newcomers per expert is at most the premium (`newcomer_living_iff`). For the first pair and the US premium of 1.46 that never holds. A newcomer's research pays at most 1.46/4.5 of the outside job, about a third (`fixed_budget_door`), and at the old lead it would have paid under a tenth (`pay_ring_fenced`). The fall opens the door to contributing and not to a living, which fits the author's picture of hobbyists in `paper.md` better than one of new professionals.

What it retires is the reading of the lead as a wage. *The lead fell from 16 to 4, so expertise is worth a quarter* confuses a ratio with a level: under a fixed budget with no newcomer the fall cuts nothing (`fixed_budget_door`). *AI makes researchers more productive, so they will be paid more* holds, in the door case with the number of experts unchanged, only where buyers spend more when results get cheaper and entry fills less than the room (`expert_pay_rises_iff_door`), and the one measurement, for firms, puts ε just under 1 in the long run [BloomGriffithVanReenen02]. *If AI amplifies experts, experts are safe* fails too, since the lead can widen while the expert's pay falls (`lead_widens_pay_falls`).

What stays open is every input of the pay theorem. How spending responds has one measurement, for firms. How many newcomers come can be counted for one group. The lead on the steps left has no measurement. Whether funders count the newcomers' results is a choice.

In the model, what decides a researcher's living is not the AI alone. It is also two choices of the people who pay for research: whether to spend more when results get cheaper, and whose results to count.
