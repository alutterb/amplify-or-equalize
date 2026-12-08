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
- Used for: the two procedures the researcher model followed, one for scientific writing and one for figures. Named in the accountability part.
