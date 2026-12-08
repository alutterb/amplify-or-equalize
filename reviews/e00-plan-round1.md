
> reviewer · google/gemini-4-neon

✱ Glob "**/*" 100 matches
→ Read lean/AmplifyOrEqualize/Steps.lean
→ Read sources/ledger.md
→ Read sources/ledger.md [offset=475]
→ Read lean/Audit.lean

$ lake build --dir=lean
ℹ [18263/18265] Replayed Audit
info: Audit.lean:46:0: axiom audit: 218 declarations checked, all depend only on [propext, Classical.choice, Quot.sound]
info: Audit.lean:53:0: 'AmplifyOrEqualize.timeAfter_lt_timeBefore' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:56:0: 'AmplifyOrEqualize.leadBefore_eq_output_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:57:0: 'AmplifyOrEqualize.leadAfter_eq_output_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:58:0: 'AmplifyOrEqualize.leadBefore_eq_weighted' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:59:0: 'AmplifyOrEqualize.leadBefore_between' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:60:0: 'AmplifyOrEqualize.leadAfter_eq_weighted' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:61:0: 'AmplifyOrEqualize.leadAfter_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:64:0: 'AmplifyOrEqualize.lead_widens_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:65:0: 'AmplifyOrEqualize.lead_widens_iff_share' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:66:0: 'AmplifyOrEqualize.lead_narrows_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:67:0: 'AmplifyOrEqualize.lead_same_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:68:0: 'AmplifyOrEqualize.lead_widens_iff_of_machine_time' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:69:0: 'AmplifyOrEqualize.lead_widens_of_less_machine_time' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:70:0: 'AmplifyOrEqualize.leadAfter_eq_one_of_left_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:71:0: 'AmplifyOrEqualize.gap_widens_while_lead_narrows' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:72:0: 'AmplifyOrEqualize.lead_widens_of_taken_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:73:0: 'AmplifyOrEqualize.gap_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:74:0: 'AmplifyOrEqualize.gap_widens_of_taken_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:77:0: 'AmplifyOrEqualize.entry_ignores_taken' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:78:0: 'AmplifyOrEqualize.not_contributesAfter_of_left_gt' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:79:0: 'AmplifyOrEqualize.contributesAfter_of_left_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:80:0: 'AmplifyOrEqualize.door_opens_and_lead_widens' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:81:0: 'AmplifyOrEqualize.example_numbers' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:82:0: 'AmplifyOrEqualize.example_step_leads' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:83:0: 'AmplifyOrEqualize.example_amplifying_numbers' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:84:0: 'AmplifyOrEqualize.lead_narrows_gap_widens_door_opens' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:85:0: 'AmplifyOrEqualize.collective_outproduces_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:88:0: 'AmplifyOrEqualize.leadAfterAccess_self' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:89:0: 'AmplifyOrEqualize.unequal_access_makes_a_lead' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:90:0: 'AmplifyOrEqualize.machine_time_can_reverse' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:91:0: 'AmplifyOrEqualize.quality_ratio_never_widens' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:92:0: 'AmplifyOrEqualize.product_criterion_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:93:0: 'AmplifyOrEqualize.quality_ratio_can_widen' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:94:0: 'AmplifyOrEqualize.quality_ratio_of_floor_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:97:0: 'AmplifyOrEqualize.results_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:98:0: 'AmplifyOrEqualize.pay_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:99:0: 'AmplifyOrEqualize.pay_adds_up' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:100:0: 'AmplifyOrEqualize.pay_ratio_eq_lead' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:101:0: 'AmplifyOrEqualize.newcomers_take_most_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:102:0: 'AmplifyOrEqualize.fixed_budget_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:103:0: 'AmplifyOrEqualize.priceAt_clears' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:104:0: 'AmplifyOrEqualize.payAt_one' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:105:0: 'AmplifyOrEqualize.rpow_room' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:106:0: 'AmplifyOrEqualize.pay_factor' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:107:0: 'AmplifyOrEqualize.room_at_unchanged_pay' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:108:0: 'AmplifyOrEqualize.expert_pay_change_door' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:109:0: 'AmplifyOrEqualize.expert_pay_rises_iff_door' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:110:0: 'AmplifyOrEqualize.fixed_budget_door' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:111:0: 'AmplifyOrEqualize.fixed_budget_both_in' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:112:0: 'AmplifyOrEqualize.fixed_budget_pay_falls_iff_lead_narrows' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:113:0: 'AmplifyOrEqualize.example_speedup' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:114:0: 'AmplifyOrEqualize.example_fixed_budget' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:115:0: 'AmplifyOrEqualize.example_elastic' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:116:0: 'AmplifyOrEqualize.example_inelastic' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:117:0: 'AmplifyOrEqualize.lead_narrows_pay_rises' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:118:0: 'AmplifyOrEqualize.lead_widens_pay_falls' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:119:0: 'AmplifyOrEqualize.training_repays_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:120:0: 'AmplifyOrEqualize.training_repays_in_research_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:121:0: 'AmplifyOrEqualize.career_repays_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:122:0: 'AmplifyOrEqualize.fixed_budget_margin' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:123:0: 'AmplifyOrEqualize.crowd_is_results_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:124:0: 'AmplifyOrEqualize.fixed_budget_pay_unchanged_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:125:0: 'AmplifyOrEqualize.fixed_budget_both_in_bound' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:126:0: 'AmplifyOrEqualize.newcomer_fixed_budget_both_in' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:127:0: 'AmplifyOrEqualize.pay_factor_two_parts' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:128:0: 'AmplifyOrEqualize.expert_pay_rises_alone_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:129:0: 'AmplifyOrEqualize.example_amplifying_pay' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:130:0: 'AmplifyOrEqualize.tolerable_newcomers' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:131:0: 'AmplifyOrEqualize.career_repays_door_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:132:0: 'AmplifyOrEqualize.pay_ratio_at_one_price' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:133:0: 'AmplifyOrEqualize.breakEven_undiscounted' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully (18265 jobs).

✱ Glob "**/*" in analysis · 52 matches
✱ Glob "**/*" in chunks · 6 matches
✱ Glob "**/*" in records · 5 matches
## Wrong

1. **Line 97 contradicts `expert_pay_rises_iff_door` and conflates demand with spending.** "A funder whose spending grows faster than results get cheaper turns the same AI into a raise for both" has two mathematical errors. First, even when demand is elastic ($\varepsilon > 1$)—or even when spending grows faster than results get cheaper ($\varepsilon > 2$)—an expert's pay rises in the door case only while crowding stays below the room ($1 + n/L_1 < g^{\varepsilon - 1}$, `expert_pay_rises_iff_door`). Line 49 (`example_elastic`) already shows that at $\varepsilon = 2$ with $n = 13.5$ expert pay is unchanged and with more entrants it falls; similarly at $\varepsilon = 3$ (spending rising as the square of how much cheaper results get) with $g = 4$ and $L_1 = 4.5$, any $n > 67.5$ still cuts expert pay. Second, elastic demand ($\varepsilon > 1$) means *results bought* grow faster than results get cheaper (so spending grows when results get cheaper, as line 21 states), whereas *spending* growing faster than results get cheaper requires $\varepsilon > 2$.
2. **Line 109 contradicts `records/predictions-economics.md` on the 2026 database counts.** Saying "the database counts for 2026 were not looked at" is inconsistent with `records/predictions-economics.md`, which records that two 2026 counts from the first round's delivery note were already known before predictions were written: 4,829,234 university articles (the denominator of D3) and 21,099 sole-author independent articles (4.4 per 1,000, part of the numerator). State instead that the 2026 *total* independent-article count has not yet been queried, while noting what was already known. (Also, "The analysis plan says so" refers to `analysis/plan-economics.md`, which is not yet committed, so "will say so".)
3. **Claims 2 and 3 in the Claims table (lines 81–82) drop hypotheses their cited theorems require.** Both state "exactly when" / "exactly while" conditions in terms of *the lead on the steps left* (`leadLeft`) without stating *with an AI that takes no time* (`leadAfter_zero`); with positive machine time $m > 0$, the threshold is the post-AI lead (`leadAfter m x y`), not the lead on the steps left. Claim 2 also omits *at one price* (`training_repays_in_research_iff`), and Claim 3 omits *at one price* and *whose pay does not change* for the outside job (`career_repays_iff`, which line 44 states), while its evidence cell omits `fixed_budget_door` and `leadAfter_zero`.

## Needs a qualification

1. **Undefined shorthand and fixed expert count in Claim 1 and the theorem table (lines 38–40, 80).** Claim 1 writes `(room ÷ crowding)^(1/ε)` without defining *crowding* in general (`H′/H`, the ratio of expert-equivalents after to before in `pay_factor`) and omits constant-elasticity demand ($\varepsilon > 0$) from its "At one price" clause. Rows 5–7 of the theorem table (`expert_pay_change_door`, `fixed_budget_door`, `fixed_budget_both_in`) and Claim 1's door-case crowding `1 + n/L1` also hold the number of experts $E$ unchanged before and after; add a short clause stating this so the contrast with `room_at_unchanged_pay` is explicit.
2. **Prediction E6 in `## Predictions so far` (line 115).** Line 115 says E1–E8 are all proved and flags only E4's second sentence as needing `1 < speedup m x`. E6's clause "more jobs exactly when ε > 1" requires the same hypothesis that the AI speeds up the expert (`1 < g`), and `room_at_unchanged_pay` proves only the $g^{\varepsilon - 1}$ equality, not the $\iff 1 < \varepsilon$ equivalence. Note this beside E4 or add the small iff lemma in Lean.
3. **Missing comparator in the worked US premium (line 95).** Writing "the premium is 2,307/1,578 = 1.46 [BLSEducationPays26]" does not say that $1,578 is the median weekly earnings of a *bachelor's* degree holder. Naming the comparator matters because the margin shifts sharply if measured against a master's degree instead.

## Wants more

1. **Changes to outside-job pay.** In `e04-breaks` (line 53) or `e02-estimate`, consider discussing the assumption that the outside job's pay stays fixed when AI arrives (`career_repays_iff`), since AI changing wages in bachelor's-level jobs would shift the margin $\pi/b - 1$ directly.
2. **Archival versus new-observation tracks in `e03-example`.** Because Claim 4 puts "winning the data" among the steps left while `[JWSTDataRights]` and `[DJA]` make public reduced spectra available after at most 12 months (or immediately for Large/Treasury programs), contrasting a new-observation paper with an archival-data paper in `e03-example` would clarify how the door differs on the two tracks.

## Verdict

The plan is clear, well-structured, and built on a sharp central insight backed by clean, axiom-audited Lean proofs, checked quotes, and an honest record of searches and advance predictions; the attached milestone draft also claims nothing beyond the plan. It needs one revision to fix the mathematically false concluding claim on line 97, align line 109 with what `records/predictions-economics.md` already knew about 2026 counts, and restore the dropped hypotheses in Claims 2 and 3.

SCORE: 84
