# Plan: does AI amplify research expertise or equalize it

## The question

The author's question: "whether AI with current frontier models (assuming they are able to solve hard research questions) act as amplifiers or equaliziers. Do they amplify expertise and will it enable researchers to enter a new phase of academic work that accelerates progress forward on their shoulders? Or does it act like a equalizier which allows hobbyists from all over the world to contribute research and forms as a collective?"

The author chose the evidence: a small formal model with its mathematics checked in Lean, and an analysis of public publication data with a notebook that reruns it.

The difficulty is that "amplify" and "equalize" are used for at least three different comparisons, and they do not move together. One is the ratio of an expert's output to a newcomer's. One is the difference between them. One is whether the newcomer can contribute at all. A review of the evidence under the same two words found it "still fragmentary and inconclusive" [Bigoni25], and the studies point both ways. AI help narrowed the gap between workers in an experiment [NoyZhang23], in a staggered rollout [Brynjolfsson25] and, on tasks the AI handled well, in a second experiment [DellAcqua23]. It widened the gap in a third [Otis24].

## The one idea

An AI equalizes the steps it does and amplifies the expertise it leaves: once it takes over some steps of the work, how two people compare is set by the steps they still do by hand.

## Terms

One result (a paper, a proof) takes a person some time. We split that time in two: the time on the steps the AI will take over, and the time on the steps it leaves to the person. With the AI, the taken steps cost machine time instead, the same for everyone who has access. A person's *output* is results per unit of time.

- The **lead** of one person over another is the ratio of their outputs. An AI *amplifies* expertise for a pair when the expert's lead widens, and *equalizes* when it narrows.
- The **gap** is the difference of their outputs.
- The **door**: a person *contributes* when one result fits in their time budget. The AI *opens the door* for someone who could not contribute before and can now.
- **Reach** is how much a group's results are read and cited. The model does not cover it. The data cover citations.

Publication data can tell these apart. The door shows up as papers from people who were not publishing. A change in the lead shows up among people who already were, as faster growth for the more or the less experienced. So both of the author's pictures can hold at once, for different people, on different measures, or in different kinds of work where the AI takes different steps. The model says when.

## What is already proved

The Lean project builds, and `lean/Audit.lean` checks that no theorem rests on an unproved step or an added axiom. Write x for the expert and y for the newcomer, although the definitions do not assume who is faster, and any theorem that needs it states it.

| Statement | Theorem |
| --- | --- |
| Before the AI, the lead is a weighted average of the lead on the taken steps and the lead on the steps left. The weights are the shares of x's time on each. | `leadBefore_eq_weighted` |
| With machine time m ≥ 0, the lead is a weighted average of 1 and the lead on the steps left. The weight on 1 is the machine's share of x's time. | `leadAfter_eq_weighted` |
| With a machine that takes no time, the lead is exactly the lead on the steps left. | `leadAfter_zero` |
| So with such a machine the lead widens exactly when the lead on the steps left is larger than the lead on the steps taken, and narrows exactly when it is smaller. | `lead_widens_iff`, `lead_narrows_iff` |
| With machine time m ≥ 0 there is an exact condition too, and less machine time never undoes a widening when y was the slower one before. | `lead_widens_iff_of_machine_time`, `lead_widens_of_less_machine_time` |
| If the two need the same time on the steps left, the lead with the AI is 1, for every machine time m ≥ 0. | `leadAfter_eq_one_of_left_eq` |
| If the two were equally fast on the taken steps, x is faster on the steps left, and the machine is faster than they were, then the lead widens and so does the gap. | `lead_widens_of_taken_eq`, `gap_widens_of_taken_eq` |
| The gap can widen while the lead narrows. | `gap_widens_while_lead_narrows` |
| With the AI, two people with the same budget and the same time on the steps left both contribute or neither does, whatever their times on the taken steps. A person whose steps left exceed their budget cannot contribute, for every machine time m ≥ 0. | `entry_ignores_taken`, `not_contributesAfter_of_left_gt` |
| The door can open for one person while the lead between two others widens. | `door_opens_and_lead_widens` |
| With a machine that takes no time, N people like y together produce more than one person like x exactly when N is larger than x's lead over y on the steps left. | `collective_outproduces_iff`, `leadAfter_zero` |

The headline theorem is `lead_widens_iff`. It rests on three assumptions, and each has a Lean counterexample once dropped.

- *Equal access.* If the two face different machine times, two people with identical times end up apart (`unequal_access_makes_a_lead`).
- *A machine that takes no time.* With a slow machine the lead can narrow although the lead on the steps left is the larger one (`machine_time_can_reverse`).
- *Times add up.* If instead a result's quality is the product of the qualities of its steps, and the AI lifts its steps to a floor, the ratio of the two people's quality never widens when x was at least as good on the AI's steps (`quality_ratio_never_widens`), so the criterion fails (`product_criterion_fails`). So the amplifying half of the idea is a statement about how many results a person produces. On the quality of one result, in this variant, the expert's ratio does not widen.

## Under the premise

The theorems hold for any split of the work. The premise, that the models can solve hard research questions, says which steps are taken: the solving. What is left is posing the question and checking the answer, the two skills [Bigoni25] names: "AI helps most when users can pose the right questions and verify the answers". The conclusions of this section depend on the premise. The theorems above and the data do not.

A made-up example, in months, shows the three measures coming apart. An expert needs 6 months to solve and 2 to pose and check. A newcomer needs 120 and 9, and has a budget of 24. Before the AI the newcomer cannot finish one result. With an AI that solves at once, the newcomer finishes in 9 months and is in. The expert's lead falls from about 16 to 4.5. The gap rises from about 0.12 to 0.39 results a month. Lean checks these numbers (`example_numbers`). The inputs are invented, and nothing measures them.

So under the premise the answer we will argue for is that both of the author's pictures come true together. With a machine fast enough to ignore, the lead narrows if newcomers were further behind on solving than on posing and checking (`lead_narrows_iff`). That is what "hard" suggests, and we found no measurement of it. As long as experts remain faster at posing and checking, they still produce more each, by the lead on posing and checking (`leadAfter_zero`), and the gap can widen (`lead_narrows_gap_widens_door_opens`). Hobbyists form a collective that out-produces an expert once their number exceeds that lead (`collective_outproduces_iff`). That counts only those for whom posing and checking fit in the budget, and it assumes they do not repeat each other's results and lose no time coordinating.

The nearest public case is the record of AI work on Erdős's open problems [TaoWiki]. Its maintainers describe both halves: "As long as problems and arguments are unambiguous, one can check whether an argument solves a problem" [ErdosCaveats], and to someone with an AI-found proof, "a valid Lean certificate will significantly increase the chance that your solution receives expert attention" [ErdosWhatToDo]. A news report names one person, "a software engineer, former quant researcher, and a startup founder", who got a full solution from a chat model and "formalized it with a tool called Harmonic" [TechCrunch26]. The same pages warn that "Working out what Erdős intended may require some expertise in the subject" [ErdosCaveats]. This is one field and a handful of cases, and it will be our weakest claim.

## Claims

| # | Claim | Evidence | What would show it false |
| --- | --- | --- | --- |
| 1 | With equal access and a machine that takes no time, the lead after is the lead on the steps left. It widens exactly when that is larger than the lead on the steps taken. | `leadAfter_zero`, `lead_widens_iff`, `lead_narrows_iff`, and the three counterexamples above | A proof cannot be refuted by data. Its use can: a pair of people with both step leads measured whose lead moved the other way, under equal access. |
| 2 | With the AI, whether a person can contribute depends on their budget and their time on the steps left, and not on their time on the steps taken. The door can open for one person while the lead between two others widens. | `entry_ignores_taken`, `not_contributesAfter_of_left_gt`, `door_opens_and_lead_widens` | A proof cannot be refuted by data. Its use can: under equal access, two people with the same budget and the same time on the steps left of whom only one contributes, or a person who contributes although their steps left exceed their budget. |
| 3 | Since 2023 a larger share of the record comes from people outside institutions, and they use the writing help more. | Measurements M1, M2, M3 and M6 of `analysis/plan.md`. Not yet run. | The thresholds of predictions D1 to D3 are missed. |
| 4 | Their reach did not follow, and among people already publishing the tools did not favour the most published. | Measurements M4 and M5. Not yet run. | The threshold of D4 is missed, or the ratio R of D5 is above 1.15. |
| 5 | Under the premise, entry happens where a posed question has a machine-checkable answer, and experts keep the lead where checking needs them. | The Erdős record, read through claims 1 and 2 | A field with machine checking and open questions where outsiders still do not get in, or one without them where they do. |

Claims 3 and 4 are written as we predicted them on 8 December 2026, before any data query. If the data say otherwise, the claim changes and the miss is reported.

## Which versions can be proved, refuted or only tested

- *Proved:* the conditional statements in the table above.
- *Refuted:* *AI is an amplifier* and *AI is an equalizer*, as statements about every pair of people. The model has a pair whose lead widens (`door_opens_and_lead_widens`) and a pair whose lead narrows (`lead_narrows_gap_widens_door_opens`), with the same AI and equal access. *Equal access is enough to equalize* is refuted by the same first example.
- *Only tested:* which case holds for research today. That needs the two step leads measured, and we found no study that measures them. The publication record can show the door and the reach, as description.

## The best-case conclusion

If every step works, the write-up can say more than its results: that *amplifier or equalizer* is not a fact about the AI. It is decided by the steps the AI leaves, so it can be read from two measurable ratios, and it can be changed by whoever shapes those steps. Under the premise they are posing and checking. A field that publishes its open questions and lets a machine check the answers lets newcomers in. A field where checking stays an expert's private judgment gives the same AI to everyone and keeps the expert's lead. The author's "collective" would then be something a field builds by how it checks.

## The closest published work, and what this adds

- **Claims 1 and 2.** The closest is [AutorThompson25]: what automation does to labor "depends on whether removing tasks raises or reduces the expertise required for remaining non-automated tasks", and automation that lowers the requirement "permits the entry of less expert workers". That is the same logic for occupations, wages and employment. [GansGoldfarb26] has "automation scales the value of remaining bottleneck tasks", with a single worker. [IdeTalamas25] has the same technology helping the most or the least knowledgeable depending on its autonomy. [Catalini26] puts the binding constraint at "human verification bandwidth". The earlier loop of this project left two whole-task models and wrote "Which one describes a given kind of work has to be found out by measuring" [EarlierLoop]. What we add is small and exact: the comparison of two people as a condition on two ratios, with entry kept separate, each assumption dropped in turn, and all of it checked in Lean. We did not find that condition stated, and we may have missed it.
- **Claims 3 and 4.** The closest are counts of single-author papers, which rose after late 2022 [SoloAuthor26] [SingleAuthor26], and studies of output after adopting AI for writing [Kusumegi25] [Filimonovic25]. [SoloAuthor26] reports that its rise "is not explained by the entry of new researchers". We found no count of papers from authors outside institutions before and after 2022, and none of how those papers are cited. We add those counts.
- **Claim 5.** The closest are the maintainers' own pages [ErdosCaveats] [ErdosWhatToDo] and a laboratory's case study, which says of the problems its system resolved that their open status "can be attributed to obscurity rather than difficulty" [Aletheia26]. We add only the reading through claims 1 and 2.

What we searched: fifteen web searches on 7 and 8 December 2026, listed word for word in `records/searches.md`. One looked up how the publication database can be reached. Of the other fourteen, eight were for papers and records we recalled or were pointed to, one for reviews under the words amplifier and equalizer, three for counts of papers by independent or unaffiliated authors before and after ChatGPT, and two for a model that states the two-person condition. We then read the papers these turned up, or their abstracts, as noted in `sources/ledger.md`. The last search was for a two-task model named by an earlier result [GaricanoLiWu26]. We read only its abstract, by which it is about when AI can split a task off from a job, and not about two people of different skill. This is not a systematic review.

## The riskiest step, and the fallback

The theorems are proved, so the model is not the risk. The riskiest step is measurement M1: whether papers from people outside institutions can be counted at all, in numbers large enough and on a trend steady enough before 2023 that a change would show. Its smallest version is three queries. It runs before any later chunk is written.

If it fails, the write-up falls back to claims 1, 2 and 5. The headline stays the theorem. The door and the reach are then reported from published studies only and marked as not tested by us, and whatever counts we have are shown as description.

## Predictions so far

`records/predictions.md` was committed before any search, query or proof. Of its eight statements about the model, seven were proved as stated. The eighth, A8, said that the quality ratio never widens when steps multiply. That is false as stated. It holds when the expert is at least as good on the AI's steps (`quality_ratio_never_widens`), and it can fail without that (`quality_ratio_can_widen`). The predictions about sources and data are scored in the last chunk, with the misses kept.

## Chunks, and how the twelve parts map to them

| Chunk | Holds | Parts of the write-up | Words |
| --- | --- | --- | --- |
| `01-model` | Terms, the theorems, the premise and the Erdős record | 4, first half | 1,300 |
| `02-record` | The publication data, M0 to M6, with its checks | 4, second half | 900 |
| `03-breaks` | Attempts to break it, where it fails, what it explains and retires | 6, 7, 8 | 1,500 |
| `04-frame` | Title, abstract, claims ledger, predictions, decision log, standing prediction, accountability, reproduction | 1, 2, 3, 5, 9, 10, 11, 12 | 1,900 |

The order is the order of the table. The write-up is then assembled as `paper.md` and reviewed cold. Budget: at most 6,000 words for parts 1 to 12, of which the abstract has four sentences and at most 150 words, the claims ledger three to five rows with at most 60 words a cell, and the decision log at most 300 words. Query lists, full tables and the complete prediction record go in an appendix.

Part 4 needs a first figure that carries the headline claim alone. It will show, for an amplifying pair and an equalizing pair, the two step leads on one axis, the lead before lying between them, and the lead after sitting on the lead of the steps left.

## Added after the riskiest step was run

The plan above was committed first, then the analysis plan's three smallest queries were run (8 December 2026, 12 of the day's 1,000 credits). The output is `analysis/data/m1_smallest.txt`.

The count works. Articles whose printed affiliation contains *independent researcher* number 697 in 2015 and 14,397 in 2025, so the series is large enough to read and the fallback is not needed.

The result is not the one we expected. Per 1,000 university articles the rate goes from 0.60 and 0.71 in 2018 and 2019 to 2.33 and 2.98 in 2024 and 2025. That is 4.06 times the earlier level, so prediction D1 holds by its own threshold of 1.5, and the rate is also above a straight line fitted to 2015–2022. But the rate had been growing by about 26% a year since 2015, long before the tools. A line of constant growth fitted to 2015–2022 gives 2.41 and 3.04 for 2024 and 2025, and the observed values sit just under it. So the two tests we registered were too easy: a series that grows by a steady proportion passes them with no change at all in 2023. We added the constant-growth comparison to the analysis plan as an amendment, marked as made after seeing these numbers.

What this changes. Claim 3 cannot stand as written. The record does show more papers each year from people who call themselves independent researchers, but on this first count the years of the tools continue an older trend and do not speed it up. Chunk `02-record` will report it that way, and the measurements still to run (who uses the writing help, the fields, the newcomers, the reach) will say whether anything in that group changed with the tools. Claims 1, 2 and 5 do not depend on it.

Since this section was written those measurements have been run, each after the amendment that names it (`analysis/plan.md`). They are reported in chunk `02-record` and are not part of this plan.

## What could sink it

- The model has two kinds of step and fixed times. It has no learning, so it cannot say whether a newcomer who never solves a problem still learns to pose and check one.
- Checking an answer may need the skill of finding it. Then the split into steps is not clean, and the steps left are harder for a newcomer than the model's numbers suggest.
- *Independent researcher* is a phrase some people print as their affiliation. It misses most people outside institutions.
- The data describe 2015 to 2025, when the models took over writing and coding and did not meet the premise. They can support the mechanism and cannot test the premise.
- No person outside this loop has tested any of it.
