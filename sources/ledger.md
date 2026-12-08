# Source ledger

Every source cited in the chunks and in `paper.md` is listed here with what was read and the exact words or numbers the write-up relies on.
A source enters this file only after its own page or PDF was downloaded and read on the date shown.
Quotes are verbatim. "Read" says how much of the source was read, so a reader knows how far the check went.
The saved texts are kept outside this repository, because most are under copyright. `loop/check_quotes.py` looks for every quoted passage below in the saved text of its own source.

## Models of AI, tasks and skill

### [AutorThompson25]
David Autor and Neil Thompson. "Expertise." Journal of the European Economic Association 23(4):1203–1271, 2025. https://doi.org/10.1093/jeea/jvaf023 (copy read: https://economics.mit.edu/sites/default/files/2026-03/Expertise.pdf)
Checked 2026-12-08. Read: abstract and introduction.
- The question: "When job tasks are automated, does this augment or diminish the value of labor in the tasks that remain? We argue the answer depends on whether removing tasks raises or reduces the expertise required for remaining non-automated tasks."
- Both at once: "Since the same task may be relatively expert in one occupation and inexpert in another, automation can simultaneously replace experts in some occupations while augmenting expertise in others."
- Entry: "automation that decreases expertise requirements reduces wages but permits the entry of less expert workers; automation that increases expertise requirements increases wages but reduces the set of qualified workers."
- The lecture it grew from was titled "Does Automation Replace Experts or Complement Expertise? The Answer is Yes."
- Used for: the closest published statement of the idea that what automation does to expertise depends on the tasks that remain. It is about occupations, wages and employment across four decades of automation. It does not compare two people's output, and it is not about research.

### [GansGoldfarb26]
Joshua S. Gans and Avi Goldfarb. "O-Ring Automation." NBER Working Paper 34639, January 2026. http://www.nber.org/papers/w34639
Checked 2026-12-08. Read: abstract, introduction, section 2 (model setup), section 6.
- The result nearest ours: "labour income can rise under partial automation because automation scales the value of remaining bottleneck tasks."
- The setting: "Output is the product of task qualities, as in an O-ring technology". "A single worker supplies a fixed time endowment".
- "The relevant object is not average task exposure but the structure of bottlenecks and how automation reshapes worker time around them."
- Used for: a published model in which automating some tasks raises the value of the rest. It has one worker, so it does not say what happens to the gap between two workers of different skill.

### [IdeTalamas25]
Enrique Ide and Eduard Talamàs. "Artificial Intelligence in the Knowledge Economy." arXiv:2312.05481v12, 17 May 2025 (published in the Journal of Political Economy, 2025). https://arxiv.org/abs/2312.05481
Checked 2026-12-08. Read: abstract and introduction.
- "We model AI as a technology that converts computational resources into “AI agents” that operate autonomously (as co-workers and solvers/co-pilots) or non-autonomously (solely as co-pilots). Autonomous AI primarily benefits the most knowledgeable individuals; non-autonomous AI benefits the least knowledgeable. However, output is higher with autonomous AI."
- Used for: a published model in which the same technology helps the most or the least knowledgeable depending on how it is used. Its mechanism is the organization of firms into workers and solvers, not the split of one result into steps.

### [GaricanoLiWu26]
Luis Garicano, Jin Li and Yanhui Wu. "Weak Bundle, Strong Bundle: How AI Redraws Job Boundaries." CEPR Discussion Paper 21453, 2026. https://ideas.repec.org/p/cpr/ceprdp/21453.html
Checked 2026-12-08. Read: the abstract on the RePEc page. The paper itself was not read.
- "We build a two-task model in which AI can either assist one task inside a bundled job or supply that task autonomously while a human supplies the residual task."
- "In strong-bundle occupations where tasks are not independently reallocable, AI improves performance inside the job, but does not remove the human from the bundle."
- Used for: a published two-task model, found through the last search. By its abstract it is about occupations, employment and workers' share of revenue, and about when a task can be split off from a job at all. It does not compare two people of different skill. It bears on our assumption that a result can be split into steps.

### [Catalini26]
Christian Catalini, Xiang Hui and Jane Wu. "Some Simple Economics of AGI." arXiv:2602.20946v2, 25 February 2026. https://arxiv.org/abs/2602.20946
Checked 2026-12-08. Read: extended abstract.
- "the binding constraint on growth is no longer intelligence. It is human verification bandwidth: the scarce capacity to validate outcomes, audit behavior, and underwrite meaning and responsibility when execution is abundant."
- "It also drives a shift from skill-biased to measurability-biased technical change"
- Used for: a published statement that checking becomes the scarce step once machines do the doing.

### [Bigoni25]
Maria Bigoni, Andrea Ichino, Aldo Rustichini and Giulio Zanella. "Equalizer or amplifier? How AI may reshape human cognitive differences." arXiv:2512.03902, 2 December 2025. https://arxiv.org/abs/2512.03902
Checked 2026-12-08. Read in full.
- "the evidence on whether AI equalizes the impact of cognitive ability—and, if so, in which direction—is still fragmentary and inconclusive."
- "AI helps most when users can pose the right questions and verify the answers—skills that require both time and cognitive resources."
- Used for: a recent review that poses the same question for cognitive ability and finds the evidence unsettled, and for the two skills it names: posing the question and verifying the answer.

### [EarlierLoop]
"Three receipts: evaluating research when results are cheap and understanding is not" (`paper.md`), the write-up of this project's earlier research loop, commit 31caa5e of 3 December 2026. https://github.com/alutterb/research-evaluation/blob/main/paper.md
Checked 2026-12-08. Read: section 5, "How to work", which holds the part headed "Where expertise still pays".
- Its two models: "The AI **replaces** what the person knows. The work is as good as the better of the two." "The AI **multiplies** what the person brings. The work is worth skill times capability."
- "Which one describes a given kind of work has to be found out by measuring."
- "No study we found measures experts pulling further ahead of novices on new problems when both have AI."
- "That the expert's edge grows outside it is still the white paper's guess."
- Used for: where the earlier loop left this question. It treated a whole piece of work as one of two kinds. This loop splits one result into steps, so one result can be both.

## Experiments on who gains from AI help

### [NoyZhang23]
Shakked Noy and Whitney Zhang. "Experimental Evidence on the Productivity Effects of Generative Artificial Intelligence." Working paper, 2 March 2023 (published in Science 381:187–192, 2023). https://economics.mit.edu/sites/default/files/inline-files/Noy_Zhang_1.pdf
Checked 2026-12-08. Read: abstract and the section on productivity inequality.
- "444 college-educated professionals"
- "Inequality between workers decreases, as ChatGPT compresses the productivity distribution by benefiting low-ability workers more."
- "ChatGPT mostly substitutes for worker effort rather than complementing worker skills"
- Used for: an experiment where AI help narrowed the gap between workers on a writing task.

### [Brynjolfsson25]
Erik Brynjolfsson, Danielle Li and Lindsey Raymond. "Generative AI at Work." arXiv:2304.11771v2, 6 November 2024 (published in the Quarterly Journal of Economics, 2025). https://arxiv.org/abs/2304.11771
Checked 2026-12-08. Read: abstract.
- "data from 5,172 customer support agents"
- "Less experienced and lower-skilled workers improve both the speed and quality of their output while the most experienced and highest-skilled workers see small gains in speed and small declines in quality."
- Used for: a staggered rollout where AI help narrowed the gap between less and more experienced workers.

### [DellAcqua23]
Fabrizio Dell'Acqua, Edward McFowland III, Ethan Mollick and six others. "Navigating the Jagged Technological Frontier: Field Experimental Evidence of the Effects of AI on Knowledge Worker Productivity and Quality." Harvard Business School Working Paper 24-013, 2023. https://ssrn.com/abstract=4573321 (copy read: https://mitsloan.mit.edu/sites/default/files/2023-10/SSRN-id4573321.pdf)
Checked 2026-12-08. Read: abstract and the results on skill levels.
- Inside the frontier: "the average performance threshold increasing by 43% and those above increasing by 17% compared to their own scores."
- "the bottomhalf-skill performers exhibited the most substantial surge in performance, 43%, compared to the top-half-skill subjects, 17%."
- Used for: an experiment where, on tasks the AI handled well, the weaker half gained more than the stronger half.

### [Otis24]
Nicholas G. Otis, Rowan Clarke, Solène Delecourt, David Holtz and Rembrand Koning. "The Uneven Impact of Generative AI on Entrepreneurial Performance." Working paper, February 2024 (later in Management Science, https://doi.org/10.1287/mnsc.2024.06909). Copy read: https://conference.nber.org/conf_papers/f194654.pdf
Checked 2026-12-08. Read: abstract.
- "field experiment with 640 Kenyan entrepreneurs"
- "high performers benefited by just over 15% from AI advice, whereas low performers did about 8% worse with AI assistance."
- "low performers did worse because they sought help on more challenging business tasks."
- Used for: an experiment where AI help widened the gap. The AI gave advice, and choosing what to ask and acting on the answer stayed with the person.

## Publication records since 2022

### [Kusumegi25]
Keigo Kusumegi, Xinyu Yang, Paul Ginsparg, Mathijs de Vaan, Toby Stuart and Yian Yin. "Scientific production in the era of Large Language Models." Science, 18 December 2025. https://doi.org/10.1126/science.adw3000 (author's version read: https://arxiv.org/abs/2601.13187)
Checked 2026-12-08. Read: abstract, the sections on output and on language background, the conclusion.
- The data: "2.1M preprints, 28K peer review reports, and 246M online accesses to scientific documents."
- "scientists adopting LLMs to draft manuscripts demonstrate a large increase in paper production, ranging from 23.7-89.3% depending on scientific field and author background"
- "The effect sizes for arXiv, bioRxiv, and SSRN are 36.2%, 52.9%, and 59.8%, respectively"
- For scholars with Asian names at institutions in Asia: "ranges from a low of 43.0% in arXiv to 89.3% for bioRxiv and 88.9% for SSRN." For those with Caucasian names at institutions in English-speaking countries: "more modest but still significant productivity gains of 23.7% (arXiv) to 46.2% (SSRN)."
- "the productivity effects we estimate are likely substantial enough to imply a shift in the market share of scientific production toward scholars in non-native English-speaking geographies."
- "editors and reviewers may increasingly rely on status markers such as author pedigree and institutional affiliation as signals of quality, ironically counteracting LLMs' democratizing effects on scientific production."
- Used for: the largest study of output after adopting LLMs for writing. The gain is larger for authors writing in a second language. The comparison is between adopters and similar non-adopters, so it is an association. It does not report authors outside institutions.

### [Filimonovic25]
Dragan Filimonovic, Christian Rutzer and Conny Wunsch. "GenAI-Assisted Writing and Academic Performance: Evidence from the Social and Behavioral Sciences." arXiv:2510.02408v2, 23 October 2026. https://arxiv.org/abs/2510.02408
Checked 2026-12-08. Read: abstract.
- "we estimate a 72% increase in publication output among GenAI-assisted writers relative to matched comparison authors in 2025. Across alternative specifications, the estimates range from roughly 52% to 88%."
- "Productivity gains are largest among early-career researchers and authors from countries linguistically distant from English, groups likely to face greater writing-related barriers to publication."
- Used for: a second study of output after adopting AI for writing, with the larger gain going to early-career researchers.

### [Hao26]
Qianyue Hao, Fengli Xu, Yong Li and James Evans. "Artificial Intelligence Tools Expand Scientists' Impact but Contract Science's Focus." arXiv:2412.07727v4, 29 November 2025 (marked by its authors as accepted by Nature). https://arxiv.org/abs/2412.07727
Checked 2026-12-08. Read: abstract.
- "Using a dataset of 41.3 million research papers across natural science and covering distinct eras of AI"
- "Scientists who engage in AI-augmented research publish 3.02 times more papers, receive 4.84 times more citations, and become research project leaders 1.37 years earlier than those who do not."
- "AI adoption shrinks the collective volume of scientific topics studied by 4.63% and decreases scientist's engagement with one another by 22.00%."
- Used for: the association between using AI tools in research and individual output and citations. It covers AI tools of several eras, not only language models, and it compares scientists who use them with scientists who do not.

### [SoloAuthor26]
Akira Matsui. "Return of the solo author: The changing division of labor in science in the age of generative AI." arXiv:2607.10780v1, 12 July 2026. https://arxiv.org/abs/2607.10780
Checked 2026-12-08. Read: abstract.
- "Analyzing over 300 million works across 26 fields, we find that the decades-long decline in solo authorship halted and partially reversed with ChatGPT's public release in late 2022."
- "At the individual level, the recovery is not explained by the entry of new researchers or by changes in field composition."
- Used for: the nearest published measurement to ours on the same database. It counts papers with one author, not authors outside institutions, and it finds the change among people who were already publishing.

### [SingleAuthor26]
Abdulkareem Alsudais. "Recent Reversal in Single-Authored Papers." arXiv:2611.30189, November 2026. https://arxiv.org/abs/2611.30189
Checked 2026-12-08. Read: abstract.
- On arXiv: "the single-author share rose from 10.9% in 2024 to 11.2% in 2025"
- "This latest snapshot shows the share still rising, to 14.1% in Q2 and 17.0% in Q3 of 2026, compared with 10.5% and 11.1% in the same quarters of 2025."
- Used for: a second measurement of single-author papers, on arXiv through September 2026. It does not report authors outside institutions.

### [OrgSciWork26]
Stefano Bianchini and Georgiana-Ioana Coroama. "LLMs and the Organization of Scientific Work." arXiv:2611.02996v1, 2 November 2026. https://arxiv.org/abs/2611.02996
Checked 2026-12-08. Read: abstract.
- "Using CRediT contribution statements from approximately 120,000 PLOS ONE articles published between 2018 and 2025"
- "researchers become more specialized, exhibiting narrower task portfolios and less overlap in their contributions with co-authors."
- Used for: evidence that after late 2022 the division of a paper's tasks among its authors changed.

### [AcademicIndustry26]
Shama Maganur and Mayank Kejriwal. "Structural shifts in institutional participation and collaboration within the AI arXiv preprint research ecosystem." arXiv:2602.03969v2, 9 February 2026. https://arxiv.org/abs/2602.03969
Checked 2026-12-08. Read: abstract.
- "a dataset of arXiv preprints (cs.AI) from 2021 through 2025"
- "Our results reveal an unprecedented surge in publication output following the introduction of ChatGPT, with academic institutions continuing to provide the largest volume of research."
- Used for: a study of which kinds of institution publish AI preprints. It classifies institutions as academic or industry and does not count authors outside institutions.

### [Kobak25]
Dmitry Kobak, Rita González-Márquez, Emőke-Ágnes Horvát and Jan Lause. "Delving into LLM-assisted writing in biomedical publications through excess vocabulary." arXiv:2406.07016v5, 3 July 2025 (published in Science Advances, 2025). https://arxiv.org/abs/2406.07016
Checked 2026-12-08. Read: abstract, the opening of the introduction, section 2.1, related work, discussion.
- The date we take for the arrival of the tools: "With the release of ChatGPT in November 2022"
- "we study vocabulary changes in over 15 million biomedical abstracts from 2010–2024 indexed by PubMed, and show how the appearance of LLMs led to an abrupt increase in the frequency of certain style words. This excess word analysis suggests that at least 13.5% of 2024 abstracts were processed with LLMs."
- The words: "Less common words with strong excess usage included delves (r = 28.0), underscores (r = 13.8), and showcasing (r = 10.7), together with their grammatical inflections".
- Earlier lists it confirms: "Gray (2024) described a 2-fold increase in frequency for the words intricate and meticulously in 2023, while Liang et al. (2024b) identified pivotal, intricate, showcasing, and realm as the top LLM-preferred words based on a corpus of LLM-generated text." "We found 379 style words with highly elevated frequencies in 2024, and indeed all the above examples appear in our list."
- "Importantly, this is only a lower bound"
- Used for: the method of reading LLM use from style words in abstracts, and the list of words our marker uses.

## AI and open mathematical problems

### [TaoWiki]
"AI contributions to Erdős problems." Wiki of the GitHub repository teorth/erdosproblems, page last edited 30 June 2026. https://github.com/teorth/erdosproblems/wiki/AI-contributions-to-Erd%C5%91s-problems
Checked 2026-12-08. Read in full.
- "The wiki is no longer updated. The latest data is as of Jun 30, 2026."
- "This AI Wiki collects contributions of AI systems to the understanding of Erdős problems."
- Its marks: "Full resolution." "Partial progress." "Incorrect work." "Unverified."
- Section 1(a), "AI standalone", is headed "Literature presence: comparable literature unknown." and "Human involvement: non-significant."
- Used for: the public record of which open problems AI systems resolved, by date and by whether a Lean proof exists. Sections 1(a) to 1(c) list problems and AI systems and not the people who ran them. Section 1(d) names the people, where their part was significant.

### [ErdosCaveats]
"Disclaimers and caveats." Wiki of the GitHub repository teorth/erdosproblems, page last edited 30 June 2026. https://github.com/teorth/erdosproblems/wiki/Disclaimers-and-caveats
Checked 2026-12-08. Read in full.
- "Absence of past progress may reflect obscurity rather than difficulty"
- "Working out what Erdős intended may require some expertise in the subject."
- On formal proofs: "This increases confidence in the argument and can incentivize experts to invest time into examining the argument. But note there are still possible exploits here." "Some common risks are: 1) introduction of unproved axioms; 2) misformalization of the problem statement."
- "As long as problems and arguments are unambiguous, one can check whether an argument solves a problem."
- "Such focus on problem solving may give the impression that this is the only, or primary, activity that mathematicians value in research. This is not the case. The complementary activity of theory building - construction of frameworks that naturally encapsulate mathematical phenomena - is no less essential but harder to quantify."
- "A solution to an Erdős problem does not automatically qualify as publishable paper in a journal"
- Used for: what the maintainers of that record say it does and does not show.

### [ErdosNotable]
"Notable cases of AI contributions to Erdős problems." Wiki of the GitHub repository teorth/erdosproblems, page last edited 30 June 2026. https://github.com/teorth/erdosproblems/wiki/Notable-cases-of-AI-contributions-to-Erd%C5%91s-problems
Checked 2026-12-08. Read in full.
- Problem 728, January 2026: "Regarded as the first autonomous and nontrivial solution to an Erdős problem by AI systems."
- Problem 1196, April 2026: "Obtained solution to a problem that human experts have already spent substantial effort on."
- Problem 90, May 2026: "Resolved major open problem in a mathematical area with prior widespread expert attention."
- Used for: the cases where the premise of the question, that AI can solve hard research questions, came nearest to holding in public.

### [ErdosWhatToDo]
"What to do when I think I managed to get AI to solve an Erdős problem?" Wiki of the GitHub repository teorth/erdosproblems, page last edited 30 June 2026. https://github.com/teorth/erdosproblems/wiki/What-to-do-when-I-think-I-managed-to-get-AI-to-solve-an-Erd%C5%91s-problem%3F
Checked 2026-12-08. Read in full.
- "If you are in contact with a domain expert, running your proposed solution past them for comments is highly recommended, provided you stay respectful of their time."
- "a valid Lean certificate will significantly increase the chance that your solution receives expert attention."
- "it is best if the statement of the result is formalized by a human or a third party rather than by the AI doing the proof, as the latter can lead to misformalization."
- "It has happened many times that an AI proof of an Erdős problem was announced on social media once it received preliminary positive comments from the community, only to find a few days later that there was additional context that required a correction to the post."
- Used for: what a person who is not an expert still has to do after an AI produces a proof, in the words of the people who check the submissions.

### [TechCrunch26]
Russell Brandom. "AI models are starting to crack high-level math problems." TechCrunch, 14 January 2026. https://techcrunch.com/2026/01/14/ai-models-are-starting-to-crack-high-level-math-problems/
Checked 2026-12-08. Read in full.
- "Neel Somani, who is a software engineer, former quant researcher, and a startup founder, was testing the math skills of OpenAI's new model when he made an unexpected discovery. After pasting the problem into ChatGPT and letting it think for 15 minutes, he came back to a full solution. He evaluated the proof and formalized it with a tool called Harmonic"
- "Since Christmas, 15 problems have been moved from “open” to “solved” on the Erdős website — and 11 of the solutions have specifically credited AI models as involved in the process."
- It quotes Terence Tao: "many of these easier Erdős problems are now more likely to be solved by purely AI-based methods than by human or hybrid means"
- Used for: one named case of a person without a research post who resolved an open problem with an AI and a formal proof. It is a news report of one case.

### [Aletheia26]
Tony Feng, Trieu Trinh, Garrett Bingham and 21 others. "Semi-Autonomous Mathematics Discovery with Gemini: A Case Study on the Erdős Problems." arXiv:2601.22401v3, 5 February 2026. https://arxiv.org/abs/2601.22401
Checked 2026-12-08. Read: abstract.
- A case study using Gemini "to systematically evaluate 700 conjectures labeled ‘Open’ in Bloom's Erdős Problems database."
- "AI-driven natural language verification to narrow the search space, followed by human expert evaluation to gauge correctness and novelty."
- "We address 13 problems that were marked ‘Open’ in the database: 4 through seemingly novel autonomous solutions, and 9 through identification of previous solutions in the existing literature."
- "Our findings suggest that the ‘Open’ status of the problems resolved by our AI agent can be attributed to obscurity rather than difficulty."
- Used for: a laboratory's own account of the same record, with experts doing the checking.

## The database

### [OpenAlexDocs]
OpenAlex documentation, https://help.openalex.org (pages: Example costs, OQL, Searching, Raw affiliation strings, Institution types, Work attributes, Authors, Author disambiguation, The corpus).
Checked 2026-12-08. Read: the pages named, in full.
- Access without a key: "Without a key you get $0.10/day"
- "A **raw affiliation string** (RAS) is the exact affiliation text an author printed on a work, before OpenAlex matches it to an"
- Matching to institutions: "It names exactly the right institutions for 89% of a random sample of OpenAlex strings, up from 73% for the previous version"
- Institution types: "The vocabulary is derived directly from", "the Research Organization Registry, which assigns each organization a type."
- "Universities, colleges, and medical schools that educate and employ researchers"
- The top-tenth flag: "`value` is the share of works of the same type, publication year and subfield with fewer citations in the FWCI window (the publication year plus the three following years)." "a work with no citations in that window reads 0 and is never in the top 10% or top 1%"
- Author profiles: "precision 97.1% (±0.5) and recall 91.6% (±0.8)"
- Used for: what the fields we query mean, and the access limit that sized the analysis.

## How the loop was run

### [Kassis26]
Timothy Kassis, Vinayak Agarwal, Yuhuan He, Darshil Patel and Aubrey M. Brueckner. "Scientific Agent Skills: A Library of Procedural Knowledge for Research Agents." arXiv:2609.00065, 2026. https://arxiv.org/abs/2609.00065
Checked 2026-12-08. Read: abstract.
- "We present Scientific Agent Skills, an open library of 163 such procedures in 16 areas of practice"
- "We report no task-level evaluation and no host selection rate."
- Used for: the procedures the researcher model followed, for scientific writing and for figures in both write-ups and for citations in the second. Named in the accountability part.

# The economics round

The sources below were added for the second write-up, `economics.md`. The rules are the same as above. All were read on 8 December 2026, after `records/predictions-economics.md` was committed.

## What sets a researcher's pay

### [Goolsbee98]
Austan Goolsbee. "Does Government R&D Policy Mainly Benefit Scientists and Engineers?" NBER Working Paper 6532, 1998 (American Economic Review 88(2):298–302). https://www.nber.org/papers/w6532 (page read: https://ideas.repec.org/p/nbr/nberwo/6532.html)
Checked 2026-12-08. Read: the abstract on the RePEc page. The paper itself was not read: the NBER site returned errors that day.
- "The majority of R&D spending is actually just salary payments for R&D workers. Their labor supply, however, is quite inelastic so when the government funds R&D, a significant fraction of the increased spending goes directly into higher wages."
- "conventional estimates of the effectiveness of R&D policy may be 30 to 50% too high"
- Used for: the closest published statement of pay as a budget divided among a number of researchers that is slow to change. It is about more money for the same researchers. It does not treat more researchers for the same money, and it has no second kind of researcher.

### [BloomGriffithVanReenen02]
Nick Bloom, Rachel Griffith and John Van Reenen. "Do R&D tax credits work? Evidence from a panel of countries 1979–1997." Journal of Public Economics 85(1):1–31, 2002. https://ideas.repec.org/a/eee/pubeco/v85y2002i1p1-31.html
Checked 2026-12-08. Read: the abstract on the RePEc page, which says it was borrowed from another version of the paper. The paper itself was not read.
- "We estimate that a 10% fall in the cost of R&D stimulates just over a 1% rise in the level of R&D in the short-run, and just under a 10% rise in R&D in the long-run."
- The data: "tax changes and R&D spending in nine OECD countries over a 19-year period (1979–1997)"
- Used for: the one measured response of research spending to its cost that we cite. It is for firms' own research and a change in its tax price, not for public funders and not for a fall in cost caused by AI.

### [Bessen17]
James Bessen. "Automation and Jobs: When technology boosts employment." Boston University School of Law, Law & Economics Paper No. 17-09, 12 April 2017. https://www.bu.edu/law/files/2017/04/autogro.pdf
Checked 2026-12-08. Read: abstract, introduction and the statement of the model's employment condition.
- "Sometimes productivity-enhancing technology increases industry employment instead."
- The condition: "If the demand is elastic" ... "technical change will increase employment; if demand is"
- "Using two centuries of data, a simple model of demand accurately explains the rise and fall of employment in the US textile, steel, and automotive industries."
- Used for: the published rule that whether a faster technology adds or removes jobs in an industry turns on whether demand is elastic, with one kind of worker. The sentence quoted in two pieces says elastic means an elasticity above 1 and that with inelastic demand jobs are lost.

### [AgrawalMcHaleOettl26]
Ajay K. Agrawal, John McHale and Alexander Oettl. "AI in Science." NBER Working Paper 34953, 2026. https://ideas.repec.org/p/nbr/nberwo/34953.html
Checked 2026-12-08. Read: the abstract on the RePEc page. The paper itself was not read.
- "We decompose knowledge production into a multi-stage process to shed light on the "jagged frontier" of AI in science"
- "Drawing on a task-based model that distinguishes "ordinary" from AI-expert scientists, we describe how exogenous improvements in AI yield nonlinear productivity gains amplified by the share of scientists that are AI-experts"
- Used for: the closest recent model of AI in science that has two kinds of scientist. By its abstract it is about how much is produced, not about what either kind is paid.

### [MyersContests24]
Kyle R. Myers. "Some Tradeoffs of Competition in Grant Contests." arXiv:2207.02379, revised 2024. https://arxiv.org/abs/2207.02379
Checked 2026-12-08. Read: abstract and introduction.
- "When funding public goods, resources are often allocated via mechanisms that resemble contests, especially in the case of research grants."
- "Ensuring that scientists exert socially valuable effort to obtain grants is increasingly important as grant contests become more competitive."
- Used for: a published model of research grants as a contest for a given amount of money. It is about the effort spent applying, not about pay when a second, slower kind of applicant enters.

### [Stern04]
Scott Stern. "Do Scientists Pay to Be Scientists?" Management Science 50(6):835–853, 2004. https://doi.org/10.1287/mnsc.1040.0241 (page read: https://ideas.repec.org/a/inm/ormnsc/v50y2004i6p835-853.html)
Checked 2026-12-08. Read: the abstract on the RePEc page. The paper itself was not read.
- "Using a dataset composed of multiple job offers to postdoctoral biologists, the results suggest a negative relationship between wages and science."
- "Conditional on perceived ability, scientists do indeed pay to be scientists."
- Used for: evidence that researchers accept lower pay for the chance to do science, so a test of whether training repays in money understates how long people keep choosing research.

### [BloomJones20]
Nicholas Bloom, Charles I. Jones, John Van Reenen and Michael Webb. "Are Ideas Getting Harder to Find?" American Economic Review 110(4):1104–1144, 2020. https://doi.org/10.1257/aer.20180338 (copy read: https://web.stanford.edu/~chadj/IdeaPF.pdf)
Checked 2026-12-08. Read: abstract and introduction.
- "research effort is rising substantially while research productivity is declining sharply"
- "The number of researchers required today to achieve the famous doubling of computer chip density is more than 18 times larger than the number required in the early 1970s."
- Used for: evidence that the number of researchers paid to keep up a given rate of progress has grown for decades.

### [MariniHenseke23]
G. Marini and G. Henseke. "Is a PhD worth more than a Master's in the UK labour market? The role of specialization and managerial position." Studies in Higher Education, 2023. https://doi.org/10.1080/03075079.2023.2254806 (copy read: the authors' accepted manuscript at https://discovery.ucl.ac.uk/id/eprint/10176970/)
Checked 2026-12-08. Read: abstract and introduction of the accepted manuscript.
- "We also provide a cost-benefit analysis over a life course showing that such a premium is overall modest"
- "although a PhD is arguably mostly driven by taste for scientific pursuit, a PhD has on average also an economic pay-off"
- Used for: a published estimate of whether a doctorate repays against a master's degree, for the United Kingdom. It finds a small margin. It does not ask what entry by newcomers does to that margin.

## AI and pay so far

### [HumlumVestergaard25]
Anders Humlum and Emilie Vestergaard. "Large Language Models, Small Labor Market Effects." Becker Friedman Institute Working Paper 2025-56, May 2025. https://bfi.uchicago.edu/wp-content/uploads/2025/04/BFI_WP_2025-56-3.pdf
Checked 2026-12-08. Read: abstract and introduction.
- The data: "two large-scale adoption surveys (late 2023 and 2024) covering 11 exposed occupations (25,000 workers, 7,000 workplaces), linked to matched employer-employee data in Denmark"
- "AI chatbots have had no significant impact on earnings or recorded hours in any occupation, with confidence intervals ruling out effects larger than 1%."
- "Modest productivity gains (average time savings of 3%), combined with weak wage pass-through, help explain these limited labor market effects."
- Used for: the measured effect of AI chatbots on pay through 2024, in eleven occupations in Denmark. Researchers are not one of the eleven as far as the abstract says, and the tools are chat assistants, not the AI of the author's premise.

### [Canaries26]
Erik Brynjolfsson, Bharat Chandar and Ruyu Chen. "Canaries in the Coal Mine? Six Facts about the Recent Employment Effects of Artificial Intelligence." Stanford Digital Economy Lab, version of August 2026. https://digitaleconomy.stanford.edu/app/uploads/2026/08/Canaries_August2026.pdf
Checked 2026-12-08. Read: abstract and introduction.
- "employment of young workers (ages 22–25) in AI-exposed occupations now stands 19% below where it would be had it kept pace with that of their less-exposed peers; experienced workers show no comparable gap"
- "It operates primarily through reduced hiring of young workers rather than increased separations."
- "Adjustment is occurring through employment rather than base compensation."
- Their own caution: "We interpret these facts as early, descriptive indicators—canaries in the coal mine—rather than causal estimates"
- Used for: US payroll records through June 2026, in which the change so far is in who is hired, and pay has not moved. It covers all occupations, not research.

## Funders and AI-written applications

### [NIHcap25]
National Institutes of Health. "Supporting Fairness and Originality in NIH Research Applications." Notice NOT-OD-25-132, released 17 July 2025. https://www.grants.nih.gov/grants/guide/notice-files/NOT-OD-25-132.html
Checked 2026-12-08. Read in full.
- "there is evidence that the use of AI tools has enabled Principal Investigators to submit more than 40 distinct applications in a single application submission round"
- "NIH will only accept six new, renewal, resubmission, or revision applications from an individual Principal Investigator/Program Director or Multiple Principal Investigator for all council rounds in a calendar year."
- "The percentage of applications from Principal Investigators submitting an average of more than six applications per year is relatively low"
- The reason given: "the rapid submission of large numbers of research applications from a single Principal Investigator may unfairly strain NIH’s application review processes"
- Used for: a funder with a set budget meeting AI-written applications and answering with a cap on applications per person.

### [LLMFunding26]
Yifan Qian, Zhe Wen, Alexander C. Furnas, Yue Bai, Erzhuo Shao and Dashun Wang. "The Rise of Large Language Models and the Direction and Impact of US Federal Research Funding." arXiv:2601.15485v3, 5 July 2026 (its first page says it is forthcoming in PNAS). https://arxiv.org/abs/2601.15485
Checked 2026-12-08. Read: abstract.
- "We find that LLM use rises sharply beginning in 2023 and exhibits a bimodal distribution, indicating a clear split between minimal and substantive use."
- "LLM use is positively associated with proposal success and higher early-stage publication output at NIH, whereas no comparable associations are observed at NSF."
- Used for: the one study we found of AI use in US federal grant proposals. It does not report what happened to anyone's pay or to success rates overall.

## Public statistics on pay and training

### [BLSEducationPays26]
US Bureau of Labor Statistics. "Education pays", Table 5.1, "Unemployment rates and earnings by educational attainment, 2025", last modified 1 September 2026. https://www.bls.gov/emp/tables/unemployment-earnings-education.htm
Checked 2026-12-08. Read: the table and its notes. The page refuses a plain download, so it was read through a web-fetch tool, and the saved text is that tool's copy of the table. The second of the table's notes came back as a paraphrase and is not quoted.
- Median usual weekly earnings in dollars and the unemployment rate in percent: "Doctoral degree | 2,307 | 1.8", "Master's degree | 1,876 | 2.6", "Bachelor's degree | 1,578 | 2.8"
- "Data are for persons age 25 and over."
- Not quoted, from the tool's paraphrase: earnings are for full-time wage and salary workers, and the 2025 figures are averages of eleven months, because October 2025 was not collected.
- Used for: the pay of doctorate holders over that of bachelor's and master's degree holders, all fields and all ages from 25. It compares everyone holding each degree and does not hold ability or field fixed.

### [SED24]
National Center for Science and Engineering Statistics. Survey of Earned Doctorates 2024 (NSF 25-349), Table 1-12, "Median years to research doctorate, by trend broad field of doctorate: Selected years, 1974–2024". https://ncses.nsf.gov/pubs/nsf25349/assets/data-tables/tables/nsf25349-tab001-012.pdf
Checked 2026-12-08. Read: the table and its notes, in the PDF and in the spreadsheet version.
- All fields, the last three columns being 2014, 2019 and 2024: "Since starting doctoral programa | na | na | na | na | na | na | na | na | 5.7 | 5.8 | 5.7"
- All fields: "Since starting graduate school | 7.3 | 7.7 | 8.5 | 8.7 | 8.7 | 8.2 | 8.0 | 7.7 | 7.3 | 7.5 | 7.3"
- Science and engineering: "Since starting doctoral programa | na | na | na | na | na | na | na | na | 5.7 | 5.7 | 5.6"
- Its note: "Time to doctorate from doctoral program start is based on master's degree entry if the master's degree was at the doctoral institution in the same field of study or was a prerequisite to the doctorate; otherwise, it is based on doctoral program entry."
- Used for: the length of doctoral training in the United States, 5.7 years at the median in 2024 from the start of the doctoral program and 7.3 from the start of graduate school.

### [SDR23]
National Center for Science and Engineering Statistics. Survey of Doctorate Recipients 2023 (NSF 25-321), Table 53, "Median annual salary of U.S. residing full-time employed doctoral scientists and engineers, by field of doctorate and years since doctorate: 2023". https://ncses.nsf.gov/pubs/nsf25321/assets/data-tables/tables/nsf25321-tab053.pdf
Checked 2026-12-08. Read: the table and its notes, in the PDF and in the spreadsheet version.
- Median salary and its standard error, for all full-time employed and then for those at most 5 years from the doctorate: "All fields | 137,000 | 1,500 | 105,000 | 500"
- "Astronomy and astrophysics | 130,000 | 5,500 | 82,000 | 6,500"
- "Median annual salary are for principal job and are rounded to nearest $1,000."
- Used for: what doctoral scientists and engineers in the United States are paid, overall and in astronomy.

### [NSCG23]
National Center for Science and Engineering Statistics. National Survey of College Graduates 2023 (NSF 25-322), Table 4-1, "Median annual salary of full-time employed college graduates, by major occupation, age, level of highest degree, and sex: 2023". https://ncses.nsf.gov/pubs/nsf25322/assets/data-tables/tables/nsf25322-tab004-001.pdf
Checked 2026-12-08. Read: the table and its notes, in the PDF and in the spreadsheet version.
- The columns are all degrees, bachelor's, master's, doctorate and professional, each as total, female and male. "All occupations | 85,000 | 75,000 | 100,000 | 78,000 | 66,000 | 90,000 | 93,000 | 80,000 | 118,000 | 110,000 | 98,000 | 121,000"
- "S&E occupations | 110,000 | 98,000 | 116,000 | 102,000 | 91,000 | 106,000 | 122,000 | 105,000 | 130,000 | 120,000 | 103,000 | 127,000"
- "Biological, agricultural, and other life scientists | 80,000 | 79,000 | 82,000 | 62,000 | 60,000 | 62,000 | 70,000 | 70,000 | 70,000 | 107,000"
- "Computer and mathematical scientists | 120,000 | 109,000 | 120,000 | 110,000 | 100,000 | 113,000 | 133,000 | 120,000 | 140,000 | 146,000"
- "Physical and related scientists | 83,000 | 77,000 | 88,000 | 70,000 | 70,000 | 70,000 | 80,000 | 76,000 | 83,000 | 119,000"
- "Social and related scientists | 86,000 | 84,000 | 90,000 | 87,000 | 85,000 | 87,000 | 83,000 | 76,000 | 92,000 | 90,000"
- "Engineers | 115,000 | 105,000 | 116,000 | 104,000 | 99,000 | 105,000 | 130,000 | 116,000 | 134,000 | 130,000"
- Used for: the pay of doctorate holders against bachelor's and master's degree holders within one kind of occupation, from one survey.

## How researchers spend their time

### [Myers26]
Kyle Myers, Wei Yang Tham, Jerry Thursby, Marie Thursby, Nina Cohodes, Karim Lakhani, Rachel Mural and Yilun Xu. "New Facts and Data about Professors and their Research." arXiv:2312.01442v1, 3 December 2023. https://arxiv.org/abs/2312.01442
Checked 2026-12-08. Read: abstract, the description of the survey and Finding 4.
- "We introduce a new survey of professors at roughly 150 of the most research-intensive institutions of higher education in the US."
- "Despite time being a key scientific input, the difficulty of observing even a proxy of researchers’ time allocations has severely limited our understanding of the labor component of the scientific production function."
- Its categories of time: "research (including supervising others); fundraising"
- Used for: the best survey we found of how US professors divide their time. Its categories are whole activities, such as research, fundraising and teaching. It does not divide the time on one result into posing the question, solving it and checking the answer.

### [vonHippel15]
Ted von Hippel and Courtney von Hippel. "To Apply or Not to Apply: A Survey Analysis of Grant Writing Costs and Benefits." PLOS ONE, 4 March 2015. https://doi.org/10.1371/journal.pone.0118494 (copy read: https://arxiv.org/abs/1503.04201)
Checked 2026-12-08. Read: abstract, methods and the first results section.
- "We find that the average proposal takes 116 PI hours and 55 CI hours to write"
- "116 PI and 55 CI hours likely represents a minimum commitment of one month of" full-time effort.
- Used for: the time one grant proposal takes its lead author, from a survey of astronomers and psychologists. It is about grant proposals, not proposals for telescope time.

## The worked example: early galaxies that stopped forming stars

### [Carnall23]
A. C. Carnall and twelve others. "A massive quiescent galaxy at redshift 4.658." Nature, 2023. https://doi.org/10.1038/s41586-023-06158-6 (copy read: https://arxiv.org/abs/2301.11413v2)
Checked 2026-12-08. Read: abstract, the methods section on data, and the data availability statement. The arXiv page was read for the dates.
- "Here we report the spectroscopic confirmation of a massive quiescent galaxy, GS-9209, at redshift, z = 4.658, just 1.25 billion years after the Big Bang, using JWST NIRSpec."
- "The spectroscopic data shown in Figure 1 were taken on 16th November 2022."
- First posted: "[v1] Thu, 26 Jan 2023"
- "This programme has a 12-month proprietary period, and data will automatically become publicly available via MAST on 16th November 2023."
- Used for: one of the discoveries behind the open problem, and the 71 days between its observation and its first posting.

### [Glazebrook24]
Karl Glazebrook and seventeen others. "A massive galaxy that formed its stars at z ∼ 11." Nature, 2024. https://doi.org/10.1038/s41586-024-07191-9 (copy read: https://arxiv.org/abs/2308.05606v3)
Checked 2026-12-08. Read: the opening paragraphs, the methods section on observations and fitting, and the author contributions. The arXiv page was read for the dates.
- "We observed the galaxy ZF-UDS-7329 with JWST on August 1st 2022"
- First posted: "[v1] Thu, 10 Aug 2023"
- Two fitting codes, to bound the error of method: "the potential systematic errors we also fit the spectrum using the code Prospector"
- "All software packages used in this analysis are publicly available."
- Used for: a second discovery, which took 374 days from observation to first posting, and for how its authors check an inferred history of star formation.

### [deGraaff25]
Anna de Graaff and twenty-four others. "Efficient formation of a massive quiescent galaxy at redshift 4.9." arXiv:2404.05683v3, 1 October 2024. https://arxiv.org/abs/2404.05683
Checked 2026-12-08. Read: abstract, the methods section on observations, and the data availability statement. The arXiv page was read for the dates.
- "According to current galaxy formation models, systems with such rapid stellar mass growth and early quenching are too rare to plausibly occur in the small area probed spectroscopically with JWST."
- "RUBIES-EGS-QG-1 (R.A. 214.9155459, Dec. 52.9490183) was observed in March 2024"
- First posted: "[v1] Mon, 8 Apr 2024"
- Its data: "publicly available in the DAWN JWST Archive"
- Used for: a third discovery, posted at most 38 days after its observation, with its data in a public archive.

### [Weibel25]
Andrea Weibel and twenty-eight others. "RUBIES Reveals a Massive Quiescent Galaxy at z=7.3." arXiv:2409.03829v2, 25 February 2025 (accepted by The Astrophysical Journal). https://arxiv.org/abs/2409.03829
Checked 2026-12-08. Read: abstract and the section on observations. The arXiv page was read for the dates.
- "NIRSpec spectra for RUBIES-UDS-QG-z7 were obtained on July 25, 2024"
- First posted: "[v1] Thu, 5 Sep 2024"
- Used for: a fourth discovery, posted 42 days after its observation.

### [Weller25]
Emma Jane Weller, Fabio Pacucci, Yueying Ni, Lars Hernquist and Minjung Park. "Discrepancies Between JWST Observations and Simulations of Quenched Massive Galaxies at $z > 3$: A Comparative Study With IllustrisTNG and ASTRID." The Astrophysical Journal 979(2), 2025. https://doi.org/10.3847/1538-4357/ada360 (copy read: https://arxiv.org/abs/2406.02664)
Checked 2026-12-08. Read: abstract and introduction.
- "both simulations significantly underestimate the comoving number density of quenched massive galaxies at z ≳ 3 compared to JWST observations by up to ∼ 2 dex"
- "our findings suggest the need for improved physical models of AGN feedback in galaxy formation simulations"
- Used for: why the question is open. Two leading simulations produce up to about a hundred times too few of these galaxies.

### [Nanayakkara25]
Themiya Nanayakkara and others. "The formation histories of massive and quiescent galaxies in the 3 < z < 4.5 Universe." arXiv:2410.02076. https://arxiv.org/abs/2410.02076
Checked 2026-12-08. Read: abstract.
- "The assumed SFH prior influences the star formation rate at early times, where spectral diagnostic power is limited."
- "extending spectral fitting beyond the rest-frame optical regime reduces the inferred average star formation rates in the earliest time bins of the SFH reconstruction"
- Used for: what checking means in this problem. The inferred history of a galaxy's star formation depends on choices the analyst makes, and the data cannot settle them alone. SFH is the paper's abbreviation for star-formation history.

### [JWSTCycle4TAC]
Space Telescope Science Institute. "JWST Cycle 4 TAC Results." STScI Newsletter, volume 42, issue 1, 2025. https://www.stsci.edu/contents/newsletters/2025-volume-42-issue-01/jwst-cycle-4-tac-results
Checked 2026-12-08. Read in full.
- "The total time request of the submitted 2,377 proposals was 75,138 hours (for 8,500 hours available in Cycle 4), corresponding to an over-subscription of around 9:1."
- "The Science Program is comprised of 274 proposals, with an acceptance rate of 1 in 8.6 for proposals and 1 in 8.7 for hours."
- "They were submitted by a worldwide community of 6,730 unique investigators from 61 countries"
- One step of the panels' work: "Reviewed team expertise for top ranked proposals."
- Used for: the telescope's fixed budget of observing time and how it is given out.

### [JWSTSubmission]
Space Telescope Science Institute. "JWST Proposal Submission Policies - Cycle 4." JWST User Documentation. https://jwst-docs.stsci.edu/jwst-opportunities-and-policies/past-jwst-proposal-opportunities/jwst-call-for-proposals-for-cycle-4/jwst-proposal-submission-policies-cycle-4
Checked 2026-12-08. Read: the body of the page. The saved text also holds the site's menus.
- "Investigators of any nationality or affiliation may submit and be included on JWST proposals. Institutional endorsement is not required for proposal submission. All proposals are reviewed without regard to the nationalities or affiliations of the investigators."
- Used for: who may ask for time on the telescope.

### [JWSTSelection]
Space Telescope Science Institute. "JWST Proposal Selection Procedures - Cycle 4." JWST User Documentation. https://jwst-docs.stsci.edu/jwst-opportunities-and-policies/past-jwst-proposal-opportunities/jwst-call-for-proposals-for-cycle-4/jwst-proposal-selection-procedures-cycle-4
Checked 2026-12-08. Read: the body of the page. The saved text also holds the site's menus.
- "The review panels will follow dual anonymous protocols, with the exception of a team expertise review for the highest-ranked proposals after ranking has been completed."
- "Reviewers will be instructed to evaluate these criteria based on what is written in the proposal."
- Used for: how proposals for telescope time are judged. The reviewers do not see who wrote a proposal until the ranking is done.

### [JWSTDataRights]
Space Telescope Science Institute. "JWST Data Rights and Duplications - Cycle 4." JWST User Documentation. https://jwst-docs.stsci.edu/jwst-opportunities-and-policies/past-jwst-proposal-opportunities/jwst-call-for-proposals-for-cycle-4/jwst-data-rights-and-duplications-cycle-4
Checked 2026-12-08. Read: the section on the exclusive access period.
- "For Very Small, Small and Medium GO proposals and for Survey proposals, by default this period is 12 months following the date on which the data are archived."
- "At the end of the exclusive access period, the data become available without restriction through the MAST Archive."
- "Data taken under the Treasury, Calibration, and Large Program categories will by default have no exclusive access period."
- Used for: when the telescope's data become public.

### [DJA]
Cosmic Dawn Center. "NIRSpec spectra", the DAWN JWST Archive. https://dawn-cph.github.io/dja/spectroscopy/nirspec
Checked 2026-12-08. Read: the page's introduction.
- "Here you can find various ways to access uniformly-reduced public NIRSpec datasets"
- "Searchable table of all public spectra reduced so far"
- "The msaexp software used to process the"
- Used for: that the spectra of this telescope's public programs are published already reduced, with the software that reduced them.

### [MASTImpact25]
Richard A. Shaw, Jenny L. Novacescu and thirty-two others. "The Impact of the MAST Data Archive." arXiv:2512.18101, 19 December 2025. https://arxiv.org/abs/2512.18101
Checked 2026-12-08. Read: abstract and the passage on the share of archival papers.
- "For HST in general, a first publication appears within 1.5 yr for 50% of observing programs, and within 3.8 yr for 80% of programs."
- On this telescope: "the fraction of non-GO papers (about one-third) is quite large considering that science operations began only in 2022 July"
- Used for: how long a first paper usually takes after an observation on the older space telescope, and that about a third of the papers using this telescope's data already come from people other than the team that won the observing time.

### [ReplicationBench25]
Christine Ye and twelve others. "ReplicationBench: Can AI Agents Replicate Astrophysics Research Papers?" arXiv:2510.24591v2, 23 November 2025. https://arxiv.org/abs/2510.24591
Checked 2026-12-08. Read: abstract and introduction.
- "ReplicationBench is extremely challenging for current frontier language models: even the best-performing language models score under 20%."
- "Astrophysics, where research relies heavily on archival data and computational study while requiring little real-world experimentation, is a particularly useful testbed for AI agents in scientific research."
- Used for: a measured test of AI agents on redoing published astrophysics papers. By it, the author's premise did not hold for this field in late 2025.

### [Mephisto24]
Zechang Sun, Yuan-Sen Ting, Yaobo Liang, Nan Duan, Song Huang and Zheng Cai. "Interpreting Multi-band Galaxy Observations with Large Language Model-Based Agents." arXiv:2409.14807v2, 4 August 2025. https://arxiv.org/abs/2409.14807
Checked 2026-12-08. Read: abstract.
- "mephisto attains near-human proficiency in reasoning about galaxies’ physical scenarios"
- "This represents the first demonstration of agentic research in astronomy"
- Used for: a published AI system that does one of the example's steps, fitting models of a galaxy's light to observations.
