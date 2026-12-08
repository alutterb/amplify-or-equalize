# Attempts to break it, where it fails, and what it explains

*Chunk 03. Parts 6, 7 and 8 of the write-up.*

## Attempts to break it

Every test here was run inside this loop, by the AI that wrote the proofs and the analysis, and a second AI model reviewed each section in a separate process. No person outside the loop has tested any claim.

### The theorem: each assumption dropped

The headline theorem, `lead_widens_iff`, rests on three assumptions. We dropped each one in Lean.

*Everyone has the same machine.* Give two people identical times and different machines. The one with the faster machine is ahead (`unequal_access_makes_a_lead`). So the theorem needs equal access. Where the expert also has the better model, access is a second source of lead that has nothing to do with expertise.

*The machine takes no time.* With a machine that takes time, the lead is a weighted average of 1 and the lead on the steps left, since on the machine's steps everyone is level (`leadAfter_eq_weighted`). So a slow machine pulls every lead toward 1. There is a pair whose lead on the steps left is the larger one, so the headline says widen, and whose lead narrows with a slow machine and widens with one that takes no time (`machine_time_can_reverse`).

*Times add up.* We assumed a result costs the sum of its steps' times. The other natural model makes a result's quality the product of the qualities of its steps, as in [GansGoldfarb26], where "Output is the product of task qualities, as in an O-ring technology". Let the AI lift the quality of its steps to a floor, and take the expert x and the newcomer y again. Then the ratio of x's quality to y's never increases when x was at least as good as y on the AI's steps (`quality_ratio_never_widens`), and there is a case where the criterion for times says widen and that ratio falls (`product_criterion_fails`). A product has no dilution. The ratio before is the product of the two step ratios, and lifting both people toward a floor on a factor where x was ahead cannot raise it. Both models agree on where the comparison ends. Once the floor is at or above both people's quality on its steps, the ratio is the ratio on the steps left (`quality_ratio_of_floor_ge`), as `leadAfter_zero` says for times.

So an expert who is at least as good as the newcomer on the AI's steps can pull further ahead in how many results they produce, and in the product model cannot in the quality of one result. We had predicted the second for every pair (prediction A8), which is false. If x was worse than y on the AI's steps, the floor lifts x more, and the ratio can widen even when x makes the better result overall (`quality_ratio_can_widen`).

### The record: one check for each other explanation

*The rise in independent articles is the tools.* The 2024 and 2025 rates per 1,000 university articles are within 4% of constant growth from before the tools. Three other versions of the count, in the appendix, range from 23% below their line to 7% above it.

*The 2025 doubling is the database taking in more records.* All sole-author articles grew 27% that year, against 131% for independent ones, and without Zenodo, the one repository whose intake jumped, the count still doubled. We took out only that one source, and others that grew in 2025 could still be part of it.

*The newcomer share rose because recent papers get fresh author profiles.* The same samples of sole-author university articles show a rise of 10 points, against 23 for independent authors. This removes the explanation only if profiles are split equally often in both groups. The database reports the accuracy of its author profiles as "precision 97.1% (±0.5) and recall 91.6% (±0.8)" [OpenAlexDocs] overall and not by group. Articles with no author profile also rose more in the independent sample, from 6% to 24%, than in the control, from 2% to 7%. So part or all of the remaining 13 points could still be this.

## Where it fails

The record cannot say that AI caused anything. It is a count over years in which many things changed, among them what the database takes in. The share of articles with no matched institution went from 23% in 2024 to 26% in 2025.

The label is weak. *Independent researcher* is a phrase people print by choice, and in 2024 a seventh of the articles carrying it came from sixteen journals with citation rates we cannot explain. We did not check a sample of these articles by hand.

Four registered measurements gave no usable answer, as the finding reports. The marker-word share also fell for every group in 2025, and we did not test whether the same words still mark the same tools.

The search for earlier work was fifteen web searches (`records/searches.md`), and several of the papers we cite were read only in abstract, as `sources/ledger.md` notes for each. An earlier statement of the two-person condition could have been missed.

The model leaves out four things that could each change its answer. It has no learning, so it cannot say whether a newcomer who never solves a problem still learns to pose and check one. It assumes checking can be separated from solving. If checking an answer takes most of the skill of finding it, the steps left are the hard ones for a newcomer and the door stays shut. It counts results and not their worth, so it is silent on which results get read once there are many more. And it takes the split of steps as given, though some work may not split at all. A published model of jobs sets apart work where "tasks are not independently reallocable" [GaricanoLiWu26], of which we read only the abstract.

The data years do not meet the premise, as the finding says. What we say under the premise rests on the theorems and on one field's record.

## What this explains and retires

*The studies that point both ways.* On the model's reading, AI help narrowed differences where it took over the step on which the weaker workers were furthest behind. One study reports that "ChatGPT mostly substitutes for worker effort rather than complementing worker skills" [NoyZhang23], and the gains of the weaker half in [DellAcqua23] were on tasks inside what the AI could do. It widened them in [Otis24], where the AI gave advice and deciding what to ask stayed with the person: "low performers did worse because they sought help on more challenging business tasks". The model covers only the widening. In it a machine faster than a person was on its steps makes that person faster (`timeAfter_lt_timeBefore`), so it cannot say why those low performers did worse than without the AI. None of these studies measured the two step leads, so this is a reading and not a test.

*Writing help for people far from English.* Studies of output after adopting AI for writing find the larger gains among "scholars in non-native English-speaking geographies" [Kusumegi25] and among "early-career researchers and authors from countries linguistically distant from English" [Filimonovic25]. On our reading the AI took the step on which they were furthest behind. [Kusumegi25] also warns that "editors and reviewers may increasingly rely on status markers such as author pedigree and institutional affiliation as signals of quality". That is reach, which our model leaves out and our data could not measure.

*The return of the sole author.* [SoloAuthor26] finds, across more than 300 million works, that the recent recovery of sole-author papers "is not explained by the entry of new researchers". In our sample of authors of sole-author independent articles the share of newcomers rose from 24% to 47%. Both can hold, since sole-author independent articles are 0.4% of the sole-author articles of 2025.

*The occupations result.* [AutorThompson25] already has the logic for jobs and wages, where the effect of automation "depends on whether removing tasks raises or reduces the expertise required for remaining non-automated tasks". Ours is the same idea for two people and one result, as an exact condition, with entry kept apart from the lead.

What it retires is the question as a question about the AI. In the model, *is AI an amplifier or an equalizer* has no answer from the AI alone. For a given pair, with equal access and an AI that takes no time, the answer is settled by which steps the AI leaves and by whether the pair's lead on those is larger than their lead on the steps it takes over (`lead_widens_iff`, `lead_narrows_iff`). It also retires the hope that equal access is enough to equalize. When two people were level on the AI's steps and one is faster on the rest, any machine faster than they were on those steps widens both the lead and the gap (`lead_widens_of_taken_eq`, `gap_widens_of_taken_eq`).
