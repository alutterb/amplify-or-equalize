# amplify-or-equalize

Do frontier AI models amplify research expertise, or equalize who can do research?

This repository holds one automated research loop on that question, in two rounds. An AI model wrote the work in sections, a second AI model reviewed and scored each section and then each whole write-up, and no person has checked the result.

**Start with [`paper.md`](paper.md)**, *Does AI help experts or newcomers more? It depends on what it leaves you to do*. Its main finding: the same AI equalizes one pair of people and amplifies another, depending on whether they differ more on the steps it takes or the steps it leaves.

The second round is [`economics.md`](economics.md), *An expert's lead is an exchange rate, not a wage: what an AI that narrows it does to a researcher's living*. It asks what the finding means for researchers' pay and for whether a research career still repays its training. Its main finding: an expert's lead over a newcomer is an exchange rate, not a wage. Where newcomers could not contribute before the AI and the research budget is fixed, a narrower lead cuts an expert's pay only through the newcomers who come in, and it sets how much each of them counts against that budget.

| Where | What |
| --- | --- |
| `paper.md` | The first write-up, in twelve parts with an appendix. |
| `economics.md` | The second write-up, in the same twelve parts. |
| `lean/` | The model and its proofs in Lean 4. The build checks every proof and prints the axioms behind each theorem. |
| `analysis/` | For each round, the analysis plan as registered, with its dated amendments (`plan.md`, `plan-economics.md`), the queries, the answers the database OpenAlex gave, the table of published numbers the second round uses, and the notebook that recomputes every number and figure (`analysis.ipynb`, `economics.ipynb`). |
| `records/` | For each round, the predictions written before any search, query or proof, and the list of searches. |
| `sources/ledger.md` | Every source cited, with its link, how much of it was read and the exact words relied on. |
| `chunks/`, `reviews/` | Each section as it passed, and every review as the reviewer wrote it. |
| `loop/` | The scripts that ran the reviews. |
| `milestones.json` | The major steps of the loop, two sentences each. |

To check the mathematics, run `cd lean && lake exe cache get && lake build`. To recompute the numbers and figures, see the Reproduction part of each write-up.

Two points in `paper.md` wait for the author and are marked `[AUTHOR NEEDED]`: the commitment to the first of the two forecasts, which is still a draft, and the author's own check of any claim. Three wait in `economics.md`: the choice among three titles, the commitment to its forecast, which is a draft, and the author's own check of any claim.
