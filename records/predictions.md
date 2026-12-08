# Predictions written before any search, data query or proof

Written on 7 December 2026 (8 December, about 05:00 UTC). The commit that adds this file is the dated record. At that commit the repository holds a README and nothing else: no Lean file, no source ledger, no data, no chunk.

The writer is a language model whose training data ends around the middle of 2026. Before writing this file it had read its instructions, the claim-first format, a note on the author's writing voice, a note on why model reviewers over-demand, Nicholas Carlini's essay "How to win a best paper award" (fetched from the web; the only page fetched so far), and the scripts of four earlier research loops. From one of them, the loop on how research should be evaluated, it also read the Lean file on expertise and the section "How to work", which quotes four studies of AI at work (Noy and Zhang; Brynjolfsson, Li and Raymond; Dell'Acqua and co-authors; Hao and co-authors). It had not run a web search, opened any paper on this question, queried any publication database, or written or compiled a line of Lean. Everything below about published work is recalled from training, which is why it can be wrong. Each item says what the writer already knew, because a forecast of something already known is not a forecast.

A prediction that turns out wrong stays in this file, and the write-up reports it as a miss.

## The answer we expect

The question is whether frontier AI, assumed able to solve hard research questions, amplifies expertise or equalizes it. We expect the answer to be both, on different steps of the work. The AI equalizes the steps it does, because anyone with access gets them done at the same speed. It amplifies the expertise it leaves, because once its steps cost little, a person's output is set by the steps still done by hand, and people differ on those. Under the author's premise the steps left are choosing the question and checking the answer. So we expect newcomers to get in where a question is already posed and its answer can be checked by a machine, and experts to pull ahead where checking needs an expert.

We expect the publication record since 2023 to show the first half more clearly than the second: more papers from people outside institutions, without a matching rise in how much those papers are cited.

## A. The model, as first stated

Split the work on one result into the steps the AI takes and the steps it leaves. Without AI the expert needs time a on the first and b on the second, the newcomer a′ and b′, all positive. With AI the taken steps cost machine time m ≥ 0, the same for both. Output is results per unit of time, so the expert's lead, the ratio of the two outputs, is (a′ + b′)/(a + b) before and (m + b′)/(m + b) after. We predict each statement can be proved in Lean 4 with Mathlib as stated. If one has to change, the decision log will say how.

- **A1.** With m = 0 the lead after is b′/b, the lead on the steps left. Confidence 95%.
- **A2.** With m = 0 the lead widens exactly when b′/b > a′/a, and narrows exactly when b′/b < a′/a. Confidence 95%.
- **A3.** With m > 0 the lead widens exactly when b′a − a′b > m((a′ − a) + (b′ − b)). So when the expert is no slower on any step, machine time only works against widening. Confidence 85%.
- **A4.** If the two need the same time on the steps left, the lead after is 1 for every m. Confidence 95%.
- **A5.** In levels (results per unit of time, expert minus newcomer) the gap can widen while the lead narrows: there are numbers that do both. Confidence 85%. This and A3 are the statements most likely to need a change of form.
- **A6.** Give a person a time budget B, and say they contribute when one result fits in it. A newcomer shut out before (a′ + b′ > B) gets in exactly when m + b′ ≤ B, which does not involve a′. There are numbers for which a newcomer gets in and, with the same AI, an expert's lead over another person already contributing widens. Confidence 90%.
- **A7.** If machine time differs between the two (unequal access), the lead after can exceed both b′/b and a′/a. Confidence 90%.
- **A8.** Change how steps combine: let quality be the product of step qualities, and let the AI lift each taken step to at least a floor. Then the ratio of the expert's quality to the newcomer's never widens. Confidence 90%.

## B. What the sources will say

Recalled from training and not yet opened in this session, except where marked.

- **B1.** Dell'Acqua and co-authors' consulting experiment will report a larger gain for below-average performers than for above-average ones, on the tasks the AI handled well. Confidence 85%. *Already known:* the task counts and the 19% drop outside the frontier, from the earlier loop's text.
- **B2.** Otis and co-authors' experiment with entrepreneurs in Kenya will report that an AI assistant helped high performers and hurt low performers. Confidence 80%.
- **B3.** Ide and Talamàs's model of AI in the knowledge economy will say that autonomous AI mainly benefits the most knowledgeable and non-autonomous AI the least knowledgeable. Confidence 70%.
- **B4.** A 2025 study of language models and scientific output (Kusumegi and co-authors, in Science) will report that authors who adopt them post more papers, with a larger rise for authors writing in a second language. Confidence 75%.
- **B5.** A published model will contain the logic that automating some tasks raises the return to skill on the rest. We expect Gans and Goldfarb's work on O-ring production to be one. Confidence 85%.
- **B6.** We will not find the two-person criterion of A2 (the lead widens exactly when the lead on the steps left exceeds the lead on the steps taken) stated in a published source. Confidence 60%.
- **B7.** The public record on Erdős problems will show, by 2026, solutions found with AI help by people without research posts, with proofs checked in Lean. Confidence 70%.
- **B8.** We will find no published study that reports, before and after 2022, both the share of papers from authors outside institutions and how well those papers are cited. Confidence 55%.

## D. What the publication data will show

The exact queries and thresholds are fixed in an analysis plan committed before each run. The quantities, in words:

- **D1. The door.** Count each year's papers whose author affiliation reads "independent researcher", per 1,000 papers whose affiliation names a university. The mean over 2024–2025 will be at least 1.5 times the mean over 2018–2019. Confidence 65%. It will also lie above a straight line fitted to 2015–2022. Confidence 55%.
- **D2. Who uses the tool.** In 2024–2025 the share of abstracts containing words that language models overuse will be higher among independent-researcher papers than among university papers. Confidence 70%.
- **D3. Across fields.** The rise in D1's rate will be larger in fields where the rise in D2's share is larger (positive rank correlation across fields). Confidence 60%.
- **D4. Reach.** Among each year's most-cited tenth of papers, the independent-researcher share divided by their share of all papers will be lower in 2024–2025 than in 2018–2019. Confidence 60%.
- **D5. Inside.** Among authors already publishing, compare the output growth of those with the most prior papers to those with the fewest, in a cohort that spans 2023 and in an earlier cohort that does not. The ratio between the two cohorts will lie between 0.85 and 1.15. Confidence 55%. If it leaves that band, it will be below it, meaning the less-published gained more. Confidence 55%.
- **D6.** The OpenAlex interface will answer these queries without a key or an email address. Confidence 50%. If it does not, the plan names the fallback.

## C. The loop itself

- **C1.** In at least one review round the reviewer will mark as wrong a sentence that says more than the theorem or source behind it. Confidence 85%. *Already known:* earlier loops saw this often.
- **C2.** Every chunk will pass within three review rounds. Confidence 60%.
- **C3.** The reviewer's credit will run out before the full write-up is reviewed. Confidence 85%. *Already known:* the instructions say the balance covers about seven reviews.
