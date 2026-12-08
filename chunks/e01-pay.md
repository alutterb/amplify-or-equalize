# What a lead is worth

*Chunk e01. Part 4 of the write-up, first third.*

## The difficulty

The author asked what a fall in an expert's lead from 16 to 4 does to a researcher's living. Our issue was that a lead is a ratio between two people and a living is an amount of money, and the first does not contain the second.

The two numbers come from `paper.md`. There a *result*, a paper or a proof, costs a person time on two kinds of step: the steps an AI takes over and the steps it leaves. A person's *output* is results per unit of time, and the *lead* of one person over another is the ratio of their outputs. In that write-up's first pair an expert needs 6 months on the steps the AI takes and 2 on the rest, and a newcomer needs 120 and 9. The expert produces 16.1 times as much. With an AI that takes no time they need 2 months and 9, and the lead is 4.5 (`example_numbers`). Nothing in those numbers says what either of them is paid.

## The key insight

The key insight was that a lead is an exchange rate and not a wage. It says how many newcomers add up to one expert: 16.1 before the AI and 4.5 with it. What an expert is paid depends on that rate only through how many newcomers there are to exchange, and on what the buyers of results spend.

To say that exactly we need one assumption about how results are sold. Suppose they are interchangeable, and each sells for the same price whoever made it. A person's *pay* is then the price times their output, and the expert's pay over the newcomer's is the lead, at any price (`pay_ratio_at_one_price`).

The level of pay comes from the buyers, who are funders and employers. The simplest case is a *fixed budget*: they spend a set amount whatever the price, so the price is the budget divided by the number of results. Count the field in *expert-equivalents*, its experts plus its newcomers divided by the lead (`expertEquivalents`). The field produces what that many experts would (`results_eq`), and each expert is paid the budget divided by that number (`pay_eq`).

## A fixed budget

Under a fixed budget, then, an expert's pay moves only when the field's size in expert-equivalents moves (`fixed_budget_pay_unchanged_iff`).

In the first pair the newcomer could not contribute before the AI. `paper.md` calls this the *door*: a person contributes when one result fits in the time they have. With 24 months to give, the newcomer's 129 did not fit and the 9 do (`example_numbers`). Suppose n newcomers per expert come through, and the number of experts stays the same. Each newcomer counts as 1/4.5 of an expert, the field is 1 + n/4.5 times its old size, and each expert is paid 1/(1 + n/4.5) of what they were (`fixed_budget_door`). One newcomer per expert makes that 9/11, a cut of 18%. With 4.5 per expert the pay halves (`example_fixed_budget`).

Two things are absent from that factor. One is the lead before the AI: the newcomers were outside, and their old rate never applied. The other is the expert's own speed-up, 4 times here (`example_speedup`). The experts produce four times as much, the price of a result falls to a quarter on that account, and the two cancel.

This is where the author's two numbers come in. The fall from 16.1 to 4.5 cuts no one's pay by itself: with no newcomer the factor is 1. It sets the rate at which newcomers count against the budget. Each is paid 1/4.5 of what an expert is, where at the old lead it would have been 1/16.1 (`pay_ratio_eq_lead`). And the newcomers together take more than half the budget exactly when there are more of them per expert than the lead (`newcomers_take_most_iff`), so 4.5 per expert now do what 16.1 would have.

## When spending responds

A fixed budget is one way buyers can behave. Let them respond to the price with a positive *elasticity* ε: at price p they want A × p^(−ε) results, so when results get 1% cheaper they take about ε% more. At ε = 1 the amount spent does not change, which is the fixed budget (`payAt_one`). Above 1 they spend more when results get cheaper (`spending_rises_iff`), and below 1 they spend less (`spending_falls_iff`).

Now the speed-up no longer cancels. Experts who are g times as fast make results cheaper, and a field of experts alone can then carry g^(ε−1) times as many of them at the old pay (`room_at_unchanged_pay`). Call that the *room*. For experts whom the AI makes faster, it is above 1 exactly when ε is above 1 (`room_gt_one_iff`). Call the field's size in expert-equivalents with the AI, divided by its size before, the *crowding*. The expert's pay is multiplied by

(room ÷ crowding)^(1/ε)

(`pay_factor`). In the door case with the number of experts unchanged, the crowding is 1 + n/L1, where L1 is the lead with the AI (`expert_pay_change_door`). The expert's pay rises exactly when the room is larger than the crowding (`expert_pay_rises_iff_door`).

For the first pair g is 4. With ε = 2 the room is 4. If no newcomer comes, the same experts share it: each sells four times the results at half the price, and is paid twice as much. It takes 13.5 newcomers per expert, who count as 3 more experts, to fill the room and bring the pay back to where it was (`example_elastic`). With ε = 1/2 the room is 1/2. Buyers spend less in total when results get cheaper, and the expert's pay falls to a quarter with no newcomer at all (`example_inelastic`).

![An expert's pay with the AI over pay before, against newcomers per expert, for three ways the buyers respond; the same fall in the lead gives a raise, no change or a cut.](../analysis/figures/e1-pay.png)

*Figure 1. The expert of the first pair: pay with the AI over pay before, against the newcomers per expert who come through the door. On the three coloured curves the lead falls from 16.1 to 4.5. The dotted curve counts the same newcomers at the old lead. The horizontal axis starts at 0.01, and the values with no newcomer sit at its left edge. The numbers of the pair are invented, and Lean checks the pay factors named in the text. The grey band and the two dots mark where a doctorate stops repaying. They are computed in the notebook from US pay tables, and the next section works them out.*

So the same fall in the lead goes with a raise, with no change, or with a cut. The direction of the lead settles nothing either. There are numbers where the lead narrows and the expert's pay rises (`lead_narrows_pay_rises`). There are numbers where the lead widens and the expert's pay falls, because the AI that widened it also let the newcomer through the door (`lead_widens_pay_falls`).

## When no one new comes in

`paper.md` has a second pair, whose lead widens. Both need 4 months on the steps the AI takes, and they need 1 and 4 on the rest, so the lead goes from 1.6 to 4 (`example_amplifying_numbers`). Suppose both were in the field before, one newcomer per expert, under a fixed budget. The budget then only moves between them: the expert's pay rises by 30% and the newcomer's falls by 48% (`example_amplifying_pay`). In general the expert's factor is (1 + n/L0)/(1 + n/L1), with L0 the lead before (`fixed_budget_both_in`). For any positive n it is below 1 exactly when the lead narrows (`fixed_budget_pay_falls_iff_lead_narrows`), and then it is never below L1/L0 (`fixed_budget_both_in_bound`).

That is the one case where the lead tells the direction of pay. It needs the budget fixed and the same people in the field before and after, newcomers among them.

## What this part does not show

All of it is a model. Researchers are mostly paid salaries and not a price for each result, results are not interchangeable, and the numbers of both pairs are invented. The model says which way the pressure on pay points and what it depends on. It does not say how large any of its inputs is.
