# Does AI help experts or newcomers more? It depends on what it leaves you to do

*Written by an AI model and reviewed by a second AI model, on a question set by the author. No person has checked it. The part on accountability says who did what.*

*A second write-up, [`economics.md`](economics.md), builds on this one and asks what the finding means for a researcher's pay.*

## Abstract

In a Lean-checked model where step times add and all share one instant AI, an expert's lead becomes their lead on the steps done by hand; in two invented examples it falls from 16.1-fold to 4.5-fold and rises from 1.6-fold to 4-fold. Seven of eight advance model predictions held, and the main data prediction passed tests that proved too easy: self-described independent researchers' articles had outgrown university articles by 26% a year since 2015 and kept that pace. Dropping each assumption in Lean changes the answer: unequal access separates equals, a slow AI can narrow a lead an instant one widens, and if step qualities multiply, an expert no worse on the AI's steps cannot pull further ahead. The data end before the premise that AI solves hard questions came near to holding, a 2025 doubling of sole-author independent articles is unexplained, and no person has tested any claim.

## Claims ledger

The claims keep the numbers of the plan, `chunks/00-plan.md`. Claim 3 is reworded from the plan's prediction, whose tests are D1 to D3 in part 5, to what the counts showed.

| # | Claim | Evidence | What would show it false | Status |
| --- | --- | --- | --- | --- |
| 1 | In a model where step times add up, with one instant AI for both people, the lead afterwards (how many times more one person produces than the other) is the lead on the steps left. It widens exactly when that exceeds the lead on the AI's steps, and narrows exactly when it is smaller. | Figure 1. `leadAfter_zero`, `lead_widens_iff`, `lead_narrows_iff`. Assumptions dropped: `unequal_access_makes_a_lead`, `machine_time_can_reverse`, `product_criterion_fails`. | Data cannot refute a proof. They can refute its use: a pair with equal access, a fast AI and both step leads measured, whose lead moved the other way. | Supported. Proved in Lean, not tested on people. |
| 2 | With the AI, whether a person can finish a result in their time budget (the door) depends on that budget, the machine's time and their time on the steps left, no longer on their time on the AI's steps. The door can open while a lead widens, and the difference in outputs (the gap) can widen while the lead narrows. | `entry_ignores_taken`, `not_contributesAfter_of_left_gt`, `contributesAfter_of_left_lt`, `door_opens_and_lead_widens`, `gap_widens_while_lead_narrows`. | For its use: two people with the same AI, budget and time on the steps left, of whom only one contributes. | Supported. Proved in Lean, not tested on people. |
| 3 | Independent articles, those by self-described independent researchers, grew about 26% a year against university articles from 2015 to 2022, and the total kept that pace through 2025. The sole-author ones doubled in 2025, and in a sample 47% of their authors with a profile had no earlier work in the database, against 24% in 2019. | Figure 2. Measurements M1 and M6, with M6's control. | A later snapshot with the 2025 sole-author count back on its trend, or a check by hand showing that the new profiles belong to earlier authors. | Partial. It describes and gives no cause. The plan's version passed tests that were too easy. |
| 4 | As planned: the reach of independent articles (how much they are cited) did not follow their numbers, and among people already publishing the tools (the chat models since 2022) did not favour the most published. | Figure 3 (in the appendix). Measurement M4 with look-up F1. Measurement M5, where R, the growth of the most published authors over that of the least, set against an earlier cohort, is 1.11 (0.64 to 1.87). | As registered: the threshold of prediction D4 is missed, or R is above 1.15. | Unsupported. Both thresholds were met, but sixteen journals move the citation figure and the interval for R is wider than its band. |
| 5 | Under the premise that AI can solve hard research questions, the steps left are posing and checking. Newcomers get in where posed questions have machine-checkable answers, and experts keep a lead where checking needs them. | Claims 1 and 2, read against the record of AI work on Erdős's problems [TaoWiki] [ErdosCaveats] [ErdosWhatToDo]. | A field with public open questions and machine checking where outsiders still do not get in, or a field without them where they do. | Partial. A reading of one field and a handful of cases. |

## The finding

### The difficulty

The question asks whether AI amplifies expertise or equalizes it. Our issue was saying what either word means for two people in a way a number could settle. The studies do not settle it for us. AI help narrowed the difference between stronger and weaker workers in an experiment [NoyZhang23], in a staggered rollout [Brynjolfsson25] and, on tasks the AI handled well, in a second experiment [DellAcqua23]. It widened the difference in a third [Otis24]. If *amplifier* or *equalizer* were a property of the AI alone, these results could not all hold.

### The key insight

The key insight was that a result is made in steps, and an AI takes over some of them and leaves the rest. On the steps it takes over, everyone with access has the same machine. So whatever separated two people on those steps is gone, and they can only differ on the steps they still do by hand.

The model is that and nothing more. One result (a paper, a proof) costs a person some time, and we split the time in two, both positive: the time on the steps the AI will take over, and the time on the steps it leaves (`Person`). Before the AI a result costs the sum. With the AI it costs the machine's time on its steps, which is the same for everyone and is zero or more, plus the person's own time on the steps left. A person's output is results per unit of time.

We compare two people in three ways.

- The **lead** of one person over another is the ratio of their outputs (`leadBefore_eq_output_ratio`, `leadAfter_eq_output_ratio`). Since output is one over time, x's lead over y is y's time divided by x's. The AI *amplifies* expertise for a pair when the lead of the one ahead widens, and *equalizes* when it narrows toward 1.
- The **gap** is the difference of their outputs.
- The **door**: a person *contributes* when one result fits in the time they have, which we call their budget. The AI *opens the door* for someone who could not finish a result before and can now.

How much a group's results are read and cited, their *reach*, is outside the model. The publication data cover citations.

### The lead moves to the steps left

Take an expert x and a newcomer y. Each kind of step has its own lead: how many times longer y needs than x on the steps the AI will take over, and the same on the steps left.

Before the AI, the lead on the whole result is a weighted average of those two, weighted by how x's time divides between the two kinds of step (`leadBefore_eq_weighted`). So it lies between them (`leadBefore_between`). With an AI that takes no time, the lead is exactly the lead on the steps left (`leadAfter_zero`). Hence with such an AI the lead widens exactly when the lead on the steps left is the larger of the two, and narrows exactly when it is the smaller (`lead_widens_iff`, `lead_narrows_iff`). A narrowing lead stays above 1 as long as x is still the faster one on the steps left. If y is faster there, the lead falls below 1 and y is the one ahead.

In shares of time the condition is easier to see. The AI gives each person back the time they were spending on its steps. With an AI that takes no time, the lead of x over y widens exactly when x was the one spending the larger share of their time on those steps (`lead_widens_iff_share`).

Figure 1 shows one pair of each kind. In pair A the expert needs 6 months on the steps the AI will take over and 2 on the rest, and the newcomer needs 120 and 9. The newcomer is 20 times slower on the first kind of step and 4.5 times slower on the second (`example_step_leads`), and about 16 times slower on the whole, 129 months against 8. The AI removes the step where they differed most, and the lead falls to 4.5 (`example_numbers`). In pair B both need 4 months on the steps the AI will take over, and they need 1 and 4 on the rest. Before the AI the lead is 1.6, that is 8 months against 5, because the 4 months they share dilute the difference. The AI removes the shared part and the lead rises to 4 (`example_amplifying_numbers`).

![Two pairs on one axis of leads: in pair A the lead falls from 16.1 to 4.5, in pair B it rises from 1.6 to 4.](analysis/figures/fig1-model.png)

*Figure 1. The lead before lies between the two step leads. Once an AI that takes no time takes over its steps, the lead moves to the lead on the steps left: down in pair A, up in pair B. The numbers are invented and Lean checks the arithmetic.*

So the same AI, with the same access for both people, equalizes one pair and amplifies another. In the model, *AI is an amplifier* and *AI is an equalizer* are both false as statements about every pair. Which one holds for a given pair, when the AI takes no time, can be read from two ratios.

### The gap and the door

The ratio and the difference can move in opposite directions (`gap_widens_while_lead_narrows`). In pair A the lead falls from about 16 to 4.5, and the gap rises from about 0.12 results a month to about 0.39 (`example_numbers`). Both people got faster and the expert stayed ahead, and a smaller multiple of a much larger output is a larger difference. So on this one pair, someone who counts in proportions sees an equalizer and someone who counts results sees an amplifier.

The door depends on less. With the AI, a person contributes when the machine's time plus their own time on the steps left fits in their budget. Their time on the steps the AI takes over no longer enters. Two people with the same budget who need the same time on the steps left both contribute or neither does (`entry_ignores_taken`), and a person whose steps left exceed their budget cannot contribute however fast the machine is (`not_contributesAfter_of_left_gt`). Give the newcomer of pair A a budget of 24 months. Before the AI one result takes 129 months and the newcomer is out. With the AI it takes 9 and the newcomer is in (`example_numbers`). The door can also open for one person while the lead between two others widens (`door_opens_and_lead_widens`).

The author's second picture, hobbyists forming a collective, is about numbers of people. With the AI, N people like y together produce more than one person like x exactly when N is larger than x's lead over y (`collective_outproduces_iff`). In pair A that is five newcomers, since the lead is 4.5. The count assumes each of them gets through the door. It also assumes they do not repeat each other's results and lose no time coordinating.

### Under the premise

The theorems hold for any split of the work. The premise of the question, that the models can solve hard research questions, says which steps are taken over: the solving. What is left is posing the question and checking the answer. A review of the evidence names the same two skills: "AI helps most when users can pose the right questions and verify the answers" [Bigoni25]. Everything in this section depends on the premise. The theorems above do not.

Read pair A that way, with solving as the 6 and the 120 months. Then both of the author's pictures come true together, on different measures. The newcomer gets in. With an AI fast enough to ignore, the expert's lead narrows, provided newcomers were further behind on solving than on posing and checking (`lead_narrows_iff`). That is what *hard* suggests, and we found no measurement of it. As long as the expert remains the faster one at posing and checking, the lead stays above 1 (`leadAfter_zero`), so the expert still produces more per month, and the gap in results can widen (`lead_narrows_gap_widens_door_opens`).

So under the premise the question turns into how far apart people are on posing and checking, and that is something a field can change. The nearest public case is the record of AI work on Erdős's open problems [TaoWiki]. There the questions were already posed, in a database of problems labeled open [Aletheia26], and a formal proof lets a machine check the argument. The maintainers write "As long as problems and arguments are unambiguous, one can check whether an argument solves a problem" [ErdosCaveats], and they tell someone holding an AI-found proof that "a valid Lean certificate will significantly increase the chance that your solution receives expert attention" [ErdosWhatToDo]. A news report describes one person, "a software engineer, former quant researcher, and a startup founder", who got a full solution from a chat model and "formalized it with a tool called Harmonic" [TechCrunch26].

The same pages mark where expertise is still needed. "Working out what Erdős intended may require some expertise in the subject" [ErdosCaveats], and "it is best if the statement of the result is formalized by a human or a third party rather than by the AI doing the proof" [ErdosWhatToDo]. So posing has not gone away there, since someone still has to work out what the problem means and state it formally.

This is one field and a handful of cases, and the maintainers warn that the problems solved need not have been hard ones, since "Absence of past progress may reflect obscurity rather than difficulty" [ErdosCaveats]. It shows the reading is possible, and that reading is our weakest claim.

### What the record can show

The model turns on two ratios, and we found no study that measures them for research. The public record of publications can show something narrower: whether more people outside institutions are publishing, which is the door, and whether their work is cited, which is reach. We put the questions to the database OpenAlex [OpenAlexDocs] on 8 December 2026. Everything below is description. By *the tools* we mean the chat models that followed "the release of ChatGPT in November 2022" [Kobak25], and we compare 2018–2019 with 2024–2025. Our counts end in 2025, and the premise came nearest to holding after that, since the record of AI work on Erdős's problems dates the first solution it regards as autonomous and nontrivial to January 2026 [ErdosNotable]. So these years cannot test the premise, and a count cannot show what caused a change.

We call an article *independent* when some author's printed affiliation contains the words *independent researcher*, and *university* when at least one author is at an institution the database classes as education. The label is English and people choose it for themselves, and we cannot say what share of people outside institutions use it. The analysis plan and its predictions were committed before any query that returned counts (`analysis/plan.md`). Each later addition is dated there as an amendment. The third test of the door, the look-ups we call F1 to F3 and the control sample were all added after seeing earlier results, and we say so where each appears. The notebook `analysis/analysis.ipynb` recomputes every number here from the saved answers.

### The door was already opening

Independent articles numbered 697 in 2015 and 14,397 in 2025. Per 1,000 university articles that is 0.29 and 2.98 (measurement M1). We had predicted that the rate in 2024–2025 would be at least 1.5 times the rate in 2018–2019, and that it would sit above a straight line fitted to 2015–2022. Both held, and the later rate was 4.06 times the earlier one.

Both tests turned out to be too easy. The rate grew by about 26% a year from 2015 to 2022, and a series that simply keeps that pace passes both. So after seeing the data we added a third test, which extends that constant growth to 2024 and 2025. It gives 2.41 and 3.04, and we observed 2.33 and 2.98. The total kept its earlier pace through 2023 to 2025 and did not speed up once the tools arrived (Figure 2). Three other versions of the count, in the appendix, range from 23% below their line to 7% above it.

![Independent articles per 1,000 university articles by year, with lines of constant growth: the total stays on its line, the sole-author articles rise above theirs in 2025.](analysis/figures/fig2-door.png)

*Figure 2. Solid lines are the observed rates. Each dashed line is growth at a constant yearly rate, fitted to 2015–2022 and extended.*

### In 2025 the sole-author articles doubled, and about half of a sample of their authors were new

One part of the total did leave its trend. Independent articles with a single author went from 2,974 in 2024 to 6,872 in 2025, which is 2.3 times as many. From 2015 to 2022 their rate had grown about 19% a year, and the 2024 value sat on that line. To see whether this was a change in the database, we added look-ups after seeing it (F1 to F3). Sole-author university articles grew 12% that year, and all sole-author articles 27%, to 1.73 million. One repository, Zenodo, holds 998 of the 2025 articles against 52 the year before, and its whole intake into the database swings from year to year. Outside it the count still doubled.

Are these new people? We drew 500 sole-author independent articles from 2019 and 500 from 2025 and read each author's record of works by year (M6). In the 2019 draw 470 articles had an author with a profile in the database. They came from 411 different authors, and 100 of those authors (24%) had no work in any earlier year. In the 2025 draw it was 171 of 363 authors (47%). Resampling the authors gives 20% to 28% and 42% to 52%. Counting every sampled article in place of every author gives 23% and 47%. We had predicted a rise. The draw is of articles, so an author with more articles that year is more likely to be in it.

Part of a rise like this could come from the database itself, if it more often leaves a recent paper without a profile or opens a fresh one for it. In the 2025 draw 122 of the 500 articles had no author profile, against 30 in 2019. So after seeing the result we drew the same samples for sole-author university articles, and there the share went from 15% to 25%. The rise is about 23 points among independent authors against 10 in the control. The record does not show what brought them in.

### Four measurements that could not tell

We had also registered measurements of writing help, of reach, of people already publishing and of differences across fields. None gave a usable answer, and the appendix has their numbers. Abstracts with a marker word, one of ten words that language models overuse, are more common among independent than among university articles in 2024–2025, as predicted, and they were already more common before the tools. The share of independent articles that are among the most cited is moved in 2024 by sixteen journals, so we cannot read reach from it. The ratio R, which compares the growth of the most and the least published authors and is 1 when their relative growth did not change from an earlier cohort, came out at 1.11 with an interval from 0.64 to 1.87, around a predicted band of 0.85 to 1.15. The comparison across fields had three fields.

## Predictions registered in advance

The predictions are in `records/predictions.md`, committed on 8 December 2026 at 04:57 UTC (commit 5e90d83), before any search, query or proof. The newcomer prediction is in `analysis/plan.md` (commit d44b0a5, 05:28), before any query that returned counts. The appendix names the theorem behind each model prediction.

| Prediction | Threshold | Outcome |
| --- | --- | --- |
| A1 to A7: seven statements of the model can be proved | as stated | Held, all seven. |
| A8: when step qualities multiply, the quality ratio never widens | as stated | Missed. It can widen (`quality_ratio_can_widen`) unless the expert is at least as good on the AI's steps. |
| B1 to B5: what five sources report, recalled from training before they were opened ([DellAcqua23], [Otis24], [IdeTalamas25], [Kusumegi25], [GansGoldfarb26]). B8: we find no published study of both the share and the citations of papers from authors outside institutions. D6: the database answers without a key | as stated | Held. For B8, none was found in fourteen literature searches, three of them aimed at authors outside institutions. |
| B6: the two-person condition of claim 1 is in no published source | none found | Held narrowly. [AutorThompson25] has the logic for occupations. |
| B7: the Erdős record shows people without research posts with Lean-checked AI solutions | at least one | Held in part. One named case in a news report [TechCrunch26], whose tool it does not call Lean. |
| D1: independent articles per 1,000 university articles, 2024–2025 over 2018–2019 | at least 1.5, and above a straight line | Held, 4.06. Steady growth passes both, so it tells little. |
| D2: marker words more common in independent than in university abstracts, 2024–2025 | higher | Held, 9.7% against 4.6%, and it was also higher before the tools. |
| D3: across fields, the door rose more where marker words rose more | positive rank correlation | Not testable. Three fields had enough articles. |
| D4: the share of independent articles in the top-cited tenth, over the same share for all articles, later against earlier | lower | Held, 1.88 against 2.07, and it tells nothing, since sixteen journals move it. |
| D5: the cohort ratio R | 0.85 to 1.15 | Held at 1.11. Its interval, 0.64 to 1.87, is wider than the band. |
| Newcomer share among sampled authors with a profile, for sole-author independent articles, 2025 against 2019 | higher | Held, 47% against 24%. The control rose from 15% to 25%. |

Three more predictions, C1 to C3, were about the review loop itself. They are in the appendix with their outcomes.

## Attempts to break it

Every test here was run inside this loop, by the AI that wrote the proofs and the analysis, and a second AI model reviewed each section in a separate process. No person outside the loop has tested any claim.

### The theorem: each assumption dropped

The headline theorem, `lead_widens_iff`, rests on three assumptions. We dropped each one in Lean.

*Everyone has the same machine.* Give two people identical times and different machines. The one with the faster machine is ahead (`unequal_access_makes_a_lead`). So the theorem needs equal access. Where the expert also has the better model, access is a second source of lead that has nothing to do with expertise.

*The machine takes no time.* With a machine that takes time, the lead is a weighted average of 1 and the lead on the steps left, since on the machine's steps everyone is level (`leadAfter_eq_weighted`). So a slow machine pulls every lead toward 1. There is a pair whose lead on the steps left is the larger one, so the headline says widen, and whose lead narrows with a slow machine and widens with one that takes no time (`machine_time_can_reverse`).

*Times add up.* We assumed a result costs the sum of its steps' times. The other natural model makes a result's quality the product of the qualities of its steps, as in [GansGoldfarb26], where "Output is the product of task qualities, as in an O-ring technology". Let the AI lift the quality of its steps to a floor, and take the expert x and the newcomer y again. Then the ratio of x's quality to y's never increases when x was at least as good as y on the AI's steps (`quality_ratio_never_widens`), and there is a case where the criterion for times says widen and that ratio falls (`product_criterion_fails`). A product has no dilution. The ratio before is the product of the two step ratios, and lifting both people toward a floor on a factor where x was ahead cannot raise it.

So an expert who is at least as good as the newcomer on the AI's steps can pull further ahead in how many results they produce, and in the product model cannot in the quality of one result. We had predicted the second for every pair (prediction A8), which is false. If x was worse than y on the AI's steps, the floor lifts x more, and the ratio can widen even when x makes the better result overall (`quality_ratio_can_widen`).

### The record: one check for each other explanation

*The rise in independent articles is the tools.* The 2024 and 2025 rates per 1,000 university articles are within 4% of constant growth from before the tools.

*The 2025 doubling is the database taking in more records.* All sole-author articles grew 27% that year, against 131% for independent ones, and without Zenodo, the one repository whose intake jumped, the count still doubled. We took out only that one source, and others that grew in 2025 could still be part of it.

*The newcomer share rose because recent papers get fresh author profiles.* The same samples of sole-author university articles show a rise of 10 points, against 23 for independent authors. This removes the explanation only if profiles are split equally often in both groups. The database reports the accuracy of its author profiles as "precision 97.1% (±0.5) and recall 91.6% (±0.8)" [OpenAlexDocs] overall and not by group. Articles with no author profile also rose more in the independent sample, from 6% to 24%, than in the control, from 2% to 7%. So part or all of the remaining 13 points could still be this.

## Where it fails

The record cannot say that AI caused anything. It is a count over years in which many things changed, among them what the database takes in. The share of articles with no matched institution went from 23% in 2024 to 26% in 2025.

The label is weak. *Independent researcher* is a phrase people print by choice, and in 2024 a seventh of the articles carrying it came from sixteen journals with citation rates we cannot explain. We did not check a sample of these articles by hand.

Four registered measurements gave no usable answer, as the finding reports. The marker-word share also fell for every group in 2025, and we did not test whether the same words still mark the same tools.

The search for earlier work was fourteen web searches (`records/searches.md`), and several of the papers we cite were read only in abstract, as `sources/ledger.md` notes for each. An earlier statement of the two-person condition could have been missed.

The model leaves out four things that could each change its answer. It has no learning, so it cannot say whether a newcomer who never solves a problem still learns to pose and check one. It assumes checking can be separated from solving. If checking an answer takes most of the skill of finding it, the steps left are the hard ones for a newcomer and the door stays shut. It counts results and not their worth, so it is silent on which results get read once there are many more. And it takes the split of steps as given, though some work may not split at all. A published model of jobs sets apart work where "tasks are not independently reallocable" [GaricanoLiWu26], of which we read only the abstract.

The data years do not meet the premise, as the finding says. What we say under the premise rests on the theorems and on one field's record.

## What this explains and retires

*The studies that point both ways.* On the model's reading, AI help narrowed differences where it took over the step on which the weaker workers were furthest behind. One study reports that "ChatGPT mostly substitutes for worker effort rather than complementing worker skills" [NoyZhang23], and the gains of the weaker half in [DellAcqua23] were on tasks inside what the AI could do. It widened them in [Otis24], where the AI gave advice and deciding what to ask stayed with the person: "low performers did worse because they sought help on more challenging business tasks". The model covers only the widening. In it a machine faster than a person was on its steps makes that person faster (`timeAfter_lt_timeBefore`), so it cannot say why those low performers did worse than without the AI. None of these studies measured the two step leads, so this is a reading and not a test.

*Writing help for people far from English.* Studies of output after adopting AI for writing find the larger gains among "scholars in non-native English-speaking geographies" [Kusumegi25] and among "early-career researchers and authors from countries linguistically distant from English" [Filimonovic25]. On our reading the AI took the step on which they were furthest behind.

*The occupations result.* [AutorThompson25] already has the logic for jobs and wages, where the effect of automation "depends on whether removing tasks raises or reduces the expertise required for remaining non-automated tasks". Ours is the same idea for two people and one result, as an exact condition, with entry kept apart from the lead.

What it retires is the question as a question about the AI. In the model, *is AI an amplifier or an equalizer* has no answer from the AI alone. For a given pair, with equal access and an AI that takes no time, the answer is settled by which steps the AI leaves and by whether the pair's lead on those is larger than their lead on the steps it takes over (`lead_widens_iff`, `lead_narrows_iff`). This assumes the one ahead is no slower on the steps left. If the other is faster there, the two change places (`leadAfter_zero`), and with equal step leads nothing moves (`lead_same_iff`). The model also retires the hope that equal access is enough to equalize. When two people were level on the AI's steps and one is faster on the rest, any machine faster than they were on those steps widens both the lead and the gap (`lead_widens_of_taken_eq`, `gap_widens_of_taken_eq`).

## Decision log

From the commits and reviews. Times are UTC on 8 December 2026.

- **04:57, commit 5e90d83.** Predictions committed. The first idea was already the split into steps, because the earlier loop's write-up [EarlierLoop] treated a whole piece of work as one of two kinds, so one result could not be both.
- **Searching, before 05:28.** [AutorThompson25] turned out to hold the same logic for occupations. What we claim as new shrank to the exact two-person condition, with entry kept apart and each assumption dropped in Lean.
- **Proving, before 05:28.** A8 was false as stated. The hypothesis it needs and a counterexample without it went into Lean (22b73a9).
- **05:28 to 05:29.** Analysis plan (d44b0a5), plan (70d81dd), then the riskiest step (aec1aaf). The registered tests passed and were too easy, so a constant-growth test was added and claim 3 reworded.
- **05:31 to 05:38, commits 159f55b to 6ad523b.** Each surprise led to a look-up, recorded as a dated amendment. The 2024 peaks sat in sixteen journals, which ended citations as a measure of reach. The doubled newcomer share led to the control sample. The comparison across fields had three fields, a dead end, and the cohort comparison could not tell.
- **06:01, commit c76a7fe.** The reviewer scored the plan 84 and marked four points wrong, each a sentence that did not match its theorem or its records. The revision passed at 95 (cc86d8d).
- **06:37 to 07:23, commits ea0e13b to 7defd68.** The reviewer scored the data section 82, the attempts to break it 86 and the summary parts 86. The newcomer share had counted articles where the text said authors, tied ranks were mishandled, the sentence on what the model retires had left out the lead on the AI's steps, and one draft forecast contradicted `machine_time_can_reverse`. The revisions passed at 94, 96 and 96.

## Standing prediction

The researcher model drafted both forecasts. On 8 December 2026 the author committed to the second, to be checked on 1 December 2027.

1. *The door (draft).* On 1 December 2027, run the queries m1_independent_solo and m1_university of `analysis/queries.py` with their range of years extended to 2026. Sole-author independent articles of 2026 will number at least 1.5 per 1,000 university articles. Constant growth from 2015–2022 gives 0.99 for 2026, and 2025 was 1.42. A value under 1.2 would mean the 2025 jump did not last.
2. *The lead.* In the first study that gives the same AI to people of two skill levels and reports their outputs with the AI, the AI's time on its steps and each person's time on the steps left, the lead in those outputs will lie between 1 and the lead on the steps left, nearer the second the faster the AI (`leadAfter_eq_weighted`). A lead outside that range, under equal access, counts against the use of claim 1. If no such study has appeared by 1 December 2027, the check records the forecast as untested and carries it forward.

`[AUTHOR NEEDED]` The author's commitment to forecast 1, or to a changed one. Its year, 2026, was nearly over when it was drafted, so as worded it is hardly a forecast.

The public place for counterexamples is the repository's issue page, https://github.com/alutterb/amplify-or-equalize/issues.

## Accountability

**The author decided** the question, the kinds of evidence (a small formal model checked in Lean, and public publication data with a notebook), which model writes and which reviews, the pass mark of 90, and the stop after five failed revisions. On 8 December 2026 the author turned down the researcher model's three titles and asked for a plainer one, committed to the second forecast only, and agreed to the issue page for counterexamples. An AI assistant acting for the author then wrote the title.

**The researcher model**, Claude Fable 5.2 at maximum effort, did the rest: the predictions, the model and its proofs, the queries, the analysis, the figures and this text apart from its title. On its own it added the tests and look-ups that the analysis plan records as amendments. It followed two procedures from the library of [Kassis26], one for scientific writing and one for figures.

**The reviewer model**, Gemini 4 Neon at xhigh effort, reached through OpenRouter and run by OpenCode, read each section, and then the assembled write-up, in a fresh session with read-only tools and gave a score. It could run the Lean build. It could not run the notebook or reach the web. Its reviews are in `reviews/`, one file a round, never edited.

**What verified each claim.** Lean checks every proof when the build runs, and `lean/Audit.lean` fails the build on an unfinished proof or an added axiom. The reviewer was given the exact statement of each cited theorem, to set beside the sentence that names it. The notebook recomputes the data claims from the saved answers, and the reviewer was given its outputs. A script looks up every quoted passage in the saved text of its source.

**No person has tested these claims.** The loop ran without a person in it.

`[AUTHOR NEEDED]` The author's own check of any claim, with its date, if the author makes one.

## Reproduction

The mathematics, from the root of the repository:

```
cd lean && lake exe cache get && lake build
```

It needs elan, which installs the Lean version pinned in `lean/lean-toolchain`. The first command downloads Mathlib's compiled files. The build then takes about half a minute and prints the axioms behind every theorem named here.

The data and Figures 1 to 3, with Python 3.14:

```
pip install -r analysis/requirements.txt
cd analysis && jupyter nbconvert --to notebook --execute --inplace analysis.ipynb
```

It takes about ten seconds on a laptop processor (Intel Core i7-1280P) and needs no GPU. The notebook reads the saved answers under `analysis/data/` and asks the database two questions again as a check, which `LIVE=0` skips. It rewrites its own outputs and the three figures in `analysis/figures/`.

## Appendix

**Writing help (M2).** We counted abstracts that contain at least one of ten words language models overuse, taken from the lists in [Kobak25]. Among independent articles the share went from 1.7% in 2018–2019 to 9.7% in 2024–2025, and among university articles from 0.7% to 4.6%. We had predicted the independent share would be the higher one in 2024–2025. It is, and it was also higher before the tools. Language may be one reason. The independent label is an English phrase, a university article can be in any language, and an abstract in another language cannot contain these words. The words were in use before the tools, so the share itself does not measure their use. Only a rise above the earlier level points to it, and [Kobak25] call their own estimate from excess words "only a lower bound". By year the independent share was 7.5% in 2023, 15.5% in 2024 and 5.7% in 2025, and the university share 1.8%, 4.9% and 4.4%. For independent articles with one author, a series added afterwards with F3, it was 4.8%, 8.8% and 4.9%.

**Reach (M4).** We used the share of a group's articles that are in the top tenth by citations among works of the same type, year and subfield [OpenAlexDocs]. For independent articles it was between 19% and 21% from 2018 to 2023. The same share for university articles, which we added for comparison after seeing that series, was 14% to 16%. Then the independent share was 25.8% in 2024 and 12.5% in 2025 (Figure 3). The values for the last two years will still move, because citations are counted through the third year after publication.

The 2024 jump sits in sixteen journals. Each has at least 20 independent articles that year with at least half of them in the top tenth. In twelve of the sixteen that share is above 70%, and in seven it is above 80%. Together they hold 1,423 articles, which is 14% of the year's independent articles and 48% of those with a marker word. Without them the year's figure is 17.6%. The same rule finds three journals in 2023 and four in 2025, with 1.2% and 1.3% of those years' independent articles. With four other pairs of thresholds the 2024 figure without the selected journals is between 18.1% and 19.7%. The rule was chosen after seeing the counts by journal (look-up F1, added afterwards), and we do not know how those citation rates arose. The notebook lists the journals. They mean that for this group a handful of journals can move the citation numbers, so we cannot read reach from them. Our registered comparison was independent over all articles, lower in 2024–2025 than in 2018–2019. It held, 1.88 against 2.07, and for the same reason it tells us nothing.

![By year: the share of abstracts with a marker word, and the share of articles in the top tenth by citations, for independent and university articles. Both peak for independent articles in 2024.](analysis/figures/fig3-marker-and-reach.png)

*Figure 3. Panel a also shows independent articles with one author. The sixteen journals hold about half of the 2024 independent articles with a marker word, and without them the 2024 point of panel b is at 17.6%.*

**Newcomers with many works (M6).** Some of the newcomers in the sample publish a lot at once. Of the sampled 2025 articles by newcomers, 24% have an author with five or more works in that same year, against 3% in 2019. In the control it is 7% against 3%. This counts articles, so a newcomer with many articles weighs more in it.

**An earlier finding on sole authors.** [SoloAuthor26] finds, across more than 300 million works, that the recent recovery of sole-author papers "is not explained by the entry of new researchers". In our sample of authors of sole-author independent articles the share of newcomers rose from 24% to 47%. Both can hold, since sole-author independent articles are 0.4% of the sole-author articles of 2025.

**People already publishing (M5).** Did the tools favour the most published? For each of two cohorts we drew 3,000 random articles of its year, 2019 or 2013, and picked one author with a profile from each. After dropping repeats and, as registered, authors with more than 500 earlier works (likely merged profiles), the 2019 cohort has 2,800 authors and the 2013 cohort 2,826. Each cohort is cut into thirds by the number of earlier works. A third's growth is its works per year in the fifth and sixth years after, divided by its works per year in the first three. For the 2019 cohort the later years are 2024–2025. Growth was 0.72, 1.01 and 0.77 for the bottom, middle and top thirds of the 2019 cohort, and 0.83, 1.04 and 0.80 for the 2013 cohort. R is the growth of the top third over the growth of the bottom third in the 2019 cohort, divided by the same in the 2013 cohort. It came out at 1.11, and 95% of 2,000 resamples of the authors within each third fall between 0.64 and 1.87. The code had first resampled each whole cohort, which is not what the plan says, and gave 0.66 to 1.93. We corrected it before the section on the data was first reviewed. Our prediction that R would lie between 0.85 and 1.15 held at the point estimate, but an interval that wide cannot tell an amplifier from an equalizer of that size. With the middle third in place of the bottom third, R is 0.99, with an interval from 0.77 to 1.26. A check added after seeing the result uses a share in place of a mean. The share still publishing in the later years is 86% for the top third of the 2019 cohort and 88% for the top third of the 2013 cohort, and 29% for both bottom thirds.

**Fields (M3).** Three fields have at least 200 independent articles in both periods, so the registered rank correlation says nothing. With the minimum lowered to 100, a choice made after seeing that, twelve fields do. Across them the rank correlation between a field's rise in marker words and its rise in the door is +0.24 when the door is measured by the rate of 2024–2025 over the rate of 2018–2019, and −0.38 when it is measured against constant growth, the version the first amendment added. Resampling the fields gives intervals from −0.43 to +0.89 and from −0.89 to +0.36. Neither settles the sign.

**The door in three other versions (M1).** Two were registered. With *independent scholar* added to the phrase, the later rate is 3.17 times the earlier one and the rate grew 19% a year from 2015 to 2022. Constant growth gives 2.64 and 3.15 for 2024 and 2025, and we observed 2.73 and 3.37, which is 4% and 7% above. By the letter of the third test this version opened a little faster in the years of the tools. Counting journal articles only, the later rate is 3.87 times the earlier one. Constant growth gives 2.39 and 3.02, and we observed 2.32 and 2.72, which is 3% and 10% below.

The third was computed after the first review of the data section, from answers already saved. The database matched a growing share of articles to an education institution over the years of the trend, 428 per 1,000 in 2015 and 724 in 2022 (M0), so the denominator of the registered rate was itself changing. Per 1,000 of all articles the rate grew 36% a year from 2015 to 2022. Constant growth gives 1.97 and 2.67 for 2024 and 2025, and we observed 1.67 and 2.05, which is 15% and 23% below. For sole-author articles the same denominator gives 0.57 and 0.73 against 0.49 and 0.98 observed, so their 2025 value is 34% above its line. So across the four versions the total lies between 23% below its line and 7% above it, and the sole-author jump of 2025 shows under both denominators.

**Kinds of institution (M0).** Articles with an author at an education institution were 428 per 1,000 articles in 2015, 724 in 2022, 717 in 2024 and 688 in 2025. The share of all articles with no matched institution rose in that last year, from 22.7% to 26.2% (look-up F2, added afterwards).

### The model predictions and their theorems

A1 is `leadAfter_zero`. A2 is `lead_widens_iff` and `lead_narrows_iff`, with `lead_same_iff` for the case of no change. A3 is `lead_widens_iff_of_machine_time` and `lead_widens_of_less_machine_time`. A4 is `leadAfter_eq_one_of_left_eq`. A5 is `gap_widens_while_lead_narrows`. A6 is `entry_ignores_taken` and `door_opens_and_lead_widens`. A7 is `unequal_access_makes_a_lead`, for two people with identical times, where both step leads are 1. A8 as stated is refuted by `quality_ratio_can_widen`, and holds with one more hypothesis as `quality_ratio_never_widens`.

### Predictions about the loop itself

From `records/predictions.md`, like the others.

| Prediction | Threshold | Outcome |
| --- | --- | --- |
| C1: the reviewer marks a sentence wrong for saying more than its anchor | at least once | Held, in the first review. |
| C2: every section passes review within three rounds | three | Held. The plan passed in two rounds, the model in one, the data in two, the attempts to break it in two, the summary parts in two and the assembled write-up in one. |
| C3: the reviewer's credit runs out before the write-up is reviewed | it does | Missed. The credit lasted through all ten reviews, the write-up's included. |

### Fetching the data afresh

The saved answers are the record the notebook reads, and a query whose answer is saved is not sent again. To fetch everything afresh, delete `analysis/data/raw/`, and `analysis/data/big/` if the cohort draws were run on that machine before, since they keep their pages there. Then run `python3 analysis/openalex.py run all` and `python3 analysis/openalex.py run followups`, then `python3 analysis/cohorts.py` three times, with the argument m5, then m6, then m6b. All of it fits in the 1,000 credits a day that the database allows without a key. The database keeps taking in records, so fresh counts can differ from the saved ones. The notebook's check reports the difference for two of the queries.

## Sources

Each entry is in `sources/ledger.md` with its link, how much of it was read and the exact words relied on.

- **[AutorThompson25]** David Autor and Neil Thompson. "Expertise." Journal of the European Economic Association 23(4):1203–1271, 2025. https://doi.org/10.1093/jeea/jvaf023 (copy read: https://economics.mit.edu/sites/default/files/2026-03/Expertise.pdf)
- **[GansGoldfarb26]** Joshua S. Gans and Avi Goldfarb. "O-Ring Automation." NBER Working Paper 34639, January 2026. http://www.nber.org/papers/w34639
- **[IdeTalamas25]** Enrique Ide and Eduard Talamàs. "Artificial Intelligence in the Knowledge Economy." arXiv:2312.05481v12, 17 May 2025 (published in the Journal of Political Economy, 2025). https://arxiv.org/abs/2312.05481
- **[GaricanoLiWu26]** Luis Garicano, Jin Li and Yanhui Wu. "Weak Bundle, Strong Bundle: How AI Redraws Job Boundaries." CEPR Discussion Paper 21453, 2026. https://ideas.repec.org/p/cpr/ceprdp/21453.html
- **[Bigoni25]** Maria Bigoni, Andrea Ichino, Aldo Rustichini and Giulio Zanella. "Equalizer or amplifier? How AI may reshape human cognitive differences." arXiv:2512.03902, 2 December 2025. https://arxiv.org/abs/2512.03902
- **[EarlierLoop]** "Three receipts: evaluating research when results are cheap and understanding is not" (`paper.md`), the write-up of this project's earlier research loop, commit 31caa5e of 3 December 2026. https://github.com/alutterb/research-evaluation/blob/main/paper.md
- **[NoyZhang23]** Shakked Noy and Whitney Zhang. "Experimental Evidence on the Productivity Effects of Generative Artificial Intelligence." Working paper, 2 March 2023 (published in Science 381:187–192, 2023). https://economics.mit.edu/sites/default/files/inline-files/Noy_Zhang_1.pdf
- **[Brynjolfsson25]** Erik Brynjolfsson, Danielle Li and Lindsey Raymond. "Generative AI at Work." arXiv:2304.11771v2, 6 November 2024 (published in the Quarterly Journal of Economics, 2025). https://arxiv.org/abs/2304.11771
- **[DellAcqua23]** Fabrizio Dell'Acqua, Edward McFowland III, Ethan Mollick and six others. "Navigating the Jagged Technological Frontier: Field Experimental Evidence of the Effects of AI on Knowledge Worker Productivity and Quality." Harvard Business School Working Paper 24-013, 2023. https://ssrn.com/abstract=4573321 (copy read: https://mitsloan.mit.edu/sites/default/files/2023-10/SSRN-id4573321.pdf)
- **[Otis24]** Nicholas G. Otis, Rowan Clarke, Solène Delecourt, David Holtz and Rembrand Koning. "The Uneven Impact of Generative AI on Entrepreneurial Performance." Working paper, February 2024 (later in Management Science, https://doi.org/10.1287/mnsc.2024.06909). Copy read: https://conference.nber.org/conf_papers/f194654.pdf
- **[Kusumegi25]** Keigo Kusumegi, Xinyu Yang, Paul Ginsparg, Mathijs de Vaan, Toby Stuart and Yian Yin. "Scientific production in the era of Large Language Models." Science, 18 December 2025. https://doi.org/10.1126/science.adw3000 (author's version read: https://arxiv.org/abs/2601.13187)
- **[Filimonovic25]** Dragan Filimonovic, Christian Rutzer and Conny Wunsch. "GenAI-Assisted Writing and Academic Performance: Evidence from the Social and Behavioral Sciences." arXiv:2510.02408v2, 23 October 2026. https://arxiv.org/abs/2510.02408
- **[SoloAuthor26]** Akira Matsui. "Return of the solo author: The changing division of labor in science in the age of generative AI." arXiv:2607.10780v1, 12 July 2026. https://arxiv.org/abs/2607.10780
- **[Kobak25]** Dmitry Kobak, Rita González-Márquez, Emőke-Ágnes Horvát and Jan Lause. "Delving into LLM-assisted writing in biomedical publications through excess vocabulary." arXiv:2406.07016v5, 3 July 2025 (published in Science Advances, 2025). https://arxiv.org/abs/2406.07016
- **[TaoWiki]** "AI contributions to Erdős problems." Wiki of the GitHub repository teorth/erdosproblems, page last edited 30 June 2026. https://github.com/teorth/erdosproblems/wiki/AI-contributions-to-Erd%C5%91s-problems
- **[ErdosCaveats]** "Disclaimers and caveats." Wiki of the GitHub repository teorth/erdosproblems, page last edited 30 June 2026. https://github.com/teorth/erdosproblems/wiki/Disclaimers-and-caveats
- **[ErdosNotable]** "Notable cases of AI contributions to Erdős problems." Wiki of the GitHub repository teorth/erdosproblems, page last edited 30 June 2026. https://github.com/teorth/erdosproblems/wiki/Notable-cases-of-AI-contributions-to-Erd%C5%91s-problems
- **[ErdosWhatToDo]** "What to do when I think I managed to get AI to solve an Erdős problem?" Wiki of the GitHub repository teorth/erdosproblems, page last edited 30 June 2026. https://github.com/teorth/erdosproblems/wiki/What-to-do-when-I-think-I-managed-to-get-AI-to-solve-an-Erd%C5%91s-problem%3F
- **[TechCrunch26]** Russell Brandom. "AI models are starting to crack high-level math problems." TechCrunch, 14 January 2026. https://techcrunch.com/2026/01/14/ai-models-are-starting-to-crack-high-level-math-problems/
- **[Aletheia26]** Tony Feng, Trieu Trinh, Garrett Bingham and 21 others. "Semi-Autonomous Mathematics Discovery with Gemini: A Case Study on the Erdős Problems." arXiv:2601.22401v3, 5 February 2026. https://arxiv.org/abs/2601.22401
- **[OpenAlexDocs]** OpenAlex documentation, https://help.openalex.org (pages: Example costs, OQL, Searching, Raw affiliation strings, Institution types, Work attributes, Authors, Author disambiguation, The corpus).
- **[Kassis26]** Timothy Kassis, Vinayak Agarwal, Yuhuan He, Darshil Patel and Aubrey M. Brueckner. "Scientific Agent Skills: A Library of Procedural Knowledge for Research Agents." arXiv:2609.00065, 2026. https://arxiv.org/abs/2609.00065
