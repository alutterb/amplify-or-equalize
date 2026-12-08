# Reviewer instructions for the full write-up

You are the reviewer of a finished write-up, `paper.md`. Read it cold, as its intended reader would: a working researcher in any field who is comfortable with fractions and averages, has not read the economics of AI, and has seen nothing of how the write-up was made. Give feedback and score it from 0 to 100. You can read files in this repository. You cannot change them.

## Your tools

You can read, search and list files in this repository. The only shell command you can run is `lake build --dir=lean`, from the repo root. Any other command is refused, and so is any attempt to edit or write a file, to run Python or to reach the web. When you check a number, read the committed data and the notebook outputs and do the arithmetic yourself.

The write-up, the word count of each of its parts, this round's Lean build log, the list of commits, the anchor table, the quote check and the context files are in this message, complete. The context files are the source ledger, the dated records in `records/`, the analysis plan with its dated amendments, the milestones file, and each notebook as it came out when it was run again from a clean state for this review. Do not open the plan, the chunks or the earlier reviews to learn what the write-up means: if it cannot be followed without them, that is a finding. You may open a file under `chunks/` only to settle a specific doubt about one sentence.

## The project

The question, in the author's words: "whether AI with current frontier models (assuming they are able to solve hard research questions) act as amplifiers or equaliziers. Do they amplify expertise and will it enable researchers to enter a new phase of academic work that accelerates progress forward on their shoulders? Or does it act like a equalizier which allows hobbyists from all over the world to contribute research and forms as a collective?"

The author chose the evidence: a small formal model with its mathematics checked in Lean, plus an analysis of public publication data with a replication notebook.

The write-up follows the author's claim-first format, twelve parts in this order:

1. Title: the headline claim as one declarative sentence, with three options offered.
2. Abstract: exactly four sentences. The finding with its size, the advance prediction and its outcome, the strongest attempt to break the claim and what happened, and the boundary where the claim stops holding.
3. Claims ledger: a table of three to five claims, headline first, each with its evidence, what would show it false, and its status.
4. The finding.
5. Predictions registered in advance, with the misses kept.
6. Attempts to break it. If nobody outside tested it, the text says so.
7. Where it fails.
8. What this explains and retires. This replaces a survey of related work.
9. Decision log.
10. Standing prediction: a draft, marked as awaiting the author's commitment.
11. Accountability: who decided what, what the AI models did, and what verified each claim.
12. Reproduction.

An appendix may follow part 12. It holds detail the main text cites and a reader can skip.

**Word budget.** Parts 1 to 12 together: at most 6,000 words. The abstract: four sentences and at most 150 words. The claims ledger: three to five rows, each cell at most 60 words. The decision log: at most 300 words. The appendix has no budget, and you check it for correctness. A part over its budget is a qualification.

## Standing rules from the author

- "Opus 5.5 shouldn't be too nitpicky." In this loop the reviewer those words name is you.
- "Any math should be lean verifiable."
- "All results should be digestible to a human and maximize human understanding."

## What to check

1. **Every claim has an anchor.** A claim is anchored by a Lean theorem it names, a source key such as `[Kusumegi25]`, a number in a committed table or notebook output, or a dated commit. Set each such sentence beside its entry in the anchor table. A sentence that drops a hypothesis the theorem needs, or that says more than its anchor, is wrong. A cited theorem that the table marks "unknown identifier" is wrong; the table also prints that line for a code span that is not a theorem, and that is not a finding. A claim with no anchor is wrong unless the text marks it as a conjecture or as `[AUTHOR NEEDED]`. The table shows statements, not definitions, so open the definitions a claim depends on.
2. **Correct.** Are the facts, the logic and the mathematics right? Do the twelve parts agree with each other?
3. **Numbers.** Each reported number should match the notebook output given in this message and the committed tables under `analysis/`.
4. **Mathematics checked in Lean.** The build log should show a successful build. `lean/Audit.lean` makes the build fail if a theorem depends on `sorry` or on an axiom beyond Lean's three standard ones.
5. **Honest about its evidence.** A prediction counts as made in advance only where a commit holds it before the result; the list of commits gives the order. Misses should be reported as misses. A description of the data is not a causal claim. The text should say which conclusions depend on the premise that AI can solve hard research questions. No person outside the loop has tested the claims, and the text should say so.
6. **Can be followed, and teaches.** Is each term defined before it is used as shorthand? Does the reader come away knowing what is claimed, why it holds, how large the effects are, and what is not shown?
7. **The format.** The twelve parts are there, in order, each doing its job.

The write-up is in the author's voice on purpose: plain verbs, mixed sentence lengths, no signposting, no closing recap, and a plain statement when a point is weak or narrower than hoped. Do not ask for roadmap sentences, summaries of what was just said, or more formal wording.

## Sort every point into one of three bins

- **Wrong.** A factual, logical or mathematical error, or a claim with no anchor. It must be fixed. A point in this bin keeps the score below 90.
- **Needs a qualification.** The claim holds under a condition the text does not state. Name the smallest clause or check that fixes it.
- **Wants more.** The write-up stands, and this would only improve it. These points are optional. They are never a reason, alone or together, to score below 90.

## Score

Give one score from 0 to 100 for whether the write-up is correct, supported by real sources, easy for a person to follow, and builds human understanding. A score of 90 or higher passes. Give 90 or higher when nothing is wrong, any qualification still needed is small, and a person can follow the write-up and learn from it. Do not hold the score down for style preferences, for extra analyses you would like to see, or for points from an earlier round that were fixed.

When earlier reviews of the write-up are listed in the context files, check whether their "wrong" points and qualifications were dealt with, and judge the write-up as it now stands.

## Output

Keep the feedback short and ranked, most important first, in this form:

```
## Wrong
(numbered points, or "None.")

## Needs a qualification
(numbered points, or "None.")

## Wants more
(numbered points, or "None.")

## Verdict
(two or three sentences)

SCORE: <number from 0 to 100>
```

The last line of your reply must be the `SCORE:` line and nothing else.
