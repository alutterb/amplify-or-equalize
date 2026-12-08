
> reviewer · google/gemini-4-neon

✱ Glob "**/*" 100 matches
→ Read lean/AmplifyOrEqualize/Steps.lean
→ Read lean/AmplifyOrEqualize/Variants.lean
→ Read lean/Audit.lean
→ Read analysis/door.py
→ Read analysis/queries.py
→ Read analysis/data/raw/m1_independent.json
→ Read analysis/data/raw/m1_university.json
→ Read analysis/plan.md [limit=20, offset=110]
→ Read analysis/data/raw/m0_institution_types.json [limit=60, offset=1]

$ lake build --dir=lean
ℹ [18257/18259] Replayed Audit
info: Audit.lean:46:0: axiom audit: 105 declarations checked, all depend only on [propext, Classical.choice, Quot.sound]
info: Audit.lean:53:0: 'AmplifyOrEqualize.leadBefore_eq_output_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:54:0: 'AmplifyOrEqualize.leadAfter_eq_output_ratio' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:55:0: 'AmplifyOrEqualize.leadBefore_eq_weighted' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:56:0: 'AmplifyOrEqualize.leadAfter_eq_weighted' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:57:0: 'AmplifyOrEqualize.leadAfter_zero' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:60:0: 'AmplifyOrEqualize.lead_widens_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:61:0: 'AmplifyOrEqualize.lead_narrows_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:62:0: 'AmplifyOrEqualize.lead_same_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:63:0: 'AmplifyOrEqualize.lead_widens_iff_of_machine_time' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:64:0: 'AmplifyOrEqualize.lead_widens_of_less_machine_time' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:65:0: 'AmplifyOrEqualize.leadAfter_eq_one_of_left_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:66:0: 'AmplifyOrEqualize.gap_widens_while_lead_narrows' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:67:0: 'AmplifyOrEqualize.lead_widens_of_taken_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:68:0: 'AmplifyOrEqualize.gap_formula' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:69:0: 'AmplifyOrEqualize.gap_widens_of_taken_eq' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:72:0: 'AmplifyOrEqualize.entry_ignores_taken' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:73:0: 'AmplifyOrEqualize.not_contributesAfter_of_left_gt' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:74:0: 'AmplifyOrEqualize.contributesAfter_of_left_lt' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:75:0: 'AmplifyOrEqualize.door_opens_and_lead_widens' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:76:0: 'AmplifyOrEqualize.example_numbers' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:77:0: 'AmplifyOrEqualize.lead_narrows_gap_widens_door_opens' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:78:0: 'AmplifyOrEqualize.collective_outproduces_iff' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:81:0: 'AmplifyOrEqualize.leadAfterAccess_self' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:82:0: 'AmplifyOrEqualize.unequal_access_makes_a_lead' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:83:0: 'AmplifyOrEqualize.machine_time_can_reverse' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:84:0: 'AmplifyOrEqualize.quality_ratio_never_widens' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:85:0: 'AmplifyOrEqualize.product_criterion_fails' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:86:0: 'AmplifyOrEqualize.quality_ratio_can_widen' depends on axioms: [propext, Classical.choice, Quot.sound]
info: Audit.lean:87:0: 'AmplifyOrEqualize.quality_ratio_of_floor_ge' depends on axioms: [propext, Classical.choice, Quot.sound]
Build completed successfully (18259 jobs).

→ Read sources/ledger.md
## Wrong

1. **The milestone summary (`records/milestone-draft.json`) claims more than the chunk supports.**
   - It says `"counts of published papers will then show whether people outside universities are getting in."` The plan does not measure all people outside universities (which includes industry and government labs); it counts articles printing `"independent researcher"` as an affiliation, which line 127 notes misses most people outside institutions. The chunk also treats those counts as description rather than proof of entry, and lines 117–121 already report that the first count continued a pre-2023 trend rather than speeding up.
   - It says `"A computer-checked proof shows that when everyone has the same AI, differences between people on the AI's steps stop mattering, so who pulls ahead and who gets in depends on the steps left"`. That omits that the proof is inside an additive-time model (whereas the chunk proves in `product_criterion_fails` that the criterion fails when qualities multiply), and conflates *who is ahead after* (`leadAfter`, which ignores taken steps) with *who pulls further ahead* (`lead_widens_iff`, which compares the steps left to the steps taken).
   - Rewrite the second sentence to stay inside the model, distinguish post-AI lead and entry from widening, and name the actual group being counted (self-described independent researchers, noting the first count already ran).

2. **Line 40 drops the shared-budget hypothesis of `entry_ignores_taken`.**
   - Line 40 states `"Two people with the same time on the steps left get in together or not at all, whatever their times on the taken steps"`, citing `entry_ignores_taken`.
   - The Lean theorem (`∀ {B m : ℝ} {p q : Person}, p.left = q.left → (contributesAfter B m p ↔ contributesAfter B m q)`) requires both people to share the same budget `B` (and machine time `m`), whereas line 21 defined budgets per person (*"their time budget"*). Because hobbyists and professionals typically have different budgets, dropping `"with the same time budget"` changes the claim. It also proves they share `contributesAfter` (both contribute with the AI, or neither does), not that both had the door open.

3. **Line 28 contradicts theorems in the table right below it.**
   - Line 28 says `"although no theorem assumes who is faster."` Three rows later, `lead_widens_of_less_machine_time` (line 36) assumes `x.timeBefore ≤ y.timeBefore`, `lead_widens_of_taken_eq` and `gap_widens_of_taken_eq` (line 38) assume `x.left < y.left`, and `quality_ratio_never_widens` (line 48) assumes `qy ≤ qx`.
   - Replace with `"although the definitions do not assume who is faster, and any theorem that needs it states it."`

4. **Line 88 disagrees with `records/searches.md` on the search breakdown.**
   - Line 88 counts fourteen web searches as seven for recalled/pointed-to sources, one for reviews, three for independent-author counts, and three for a two-person model. `records/searches.md` lists fifteen searches (fourteen for published work plus search 10 for OpenAlex access) and classifies the fourteen as eight recalled/pointed-to (1–6, 9, 15), one for reviews (7), three for independent-author counts (8, 11, 12), and two for a two-person model (13, 14). Align line 88 with `records/searches.md`.

## Needs a qualification

1. **Claim 4's falsifier (line 67) misfires on the low side of D5.** Claim 4 states that among people already publishing, the tools did not favour the most published, and lists `"The thresholds of D4 and D5 are missed"` as what would show it false. In `analysis/plan.md`, D5's main band is `0.85 ≤ R ≤ 1.15`, and `R < 0.85` means the *least*-published gained more—which supports rather than falsifies Claim 4. Fix: say D4 is missed or `R > 1.15`.
2. **Claim 2's falsifier (line 65) says `"The same."`, which tests Claim 1 instead.** Claim 1's falsifier checks a pair's lead moving the wrong way, not entry. State the matching test for using Claim 2 (e.g., under equal access and the same time budget, two people equal on the steps left not sharing entry status, or someone entering whose steps left exceed their budget), and mention the shared budget in Claim 2's wording as in line 40.
3. **Line 9 groups `[Brynjolfsson25]` under `"the experiments"` and omits `[DellAcqua23]`'s frontier condition.** According to `sources/ledger.md`, `[Brynjolfsson25]` is a staggered rollout rather than a randomized experiment, and `[DellAcqua23]`'s narrowing (43% vs 17%) holds on tasks inside the AI's frontier. Saying `"the empirical studies"` (or `"experiments and field rollouts"`) and noting `"on tasks the AI handles well"` fixes both.
4. **Line 22 says `"Reach is how much a group's results are read and cited. ... The data do."`** Measurement M4 in `analysis/plan.md` measures only citations (OpenAlex's top-tenth cited flag), not readership. Fix: `"The data cover citations."`
5. **Line 56 assumes experts remain faster on posing and checking.** `"Experts still produce more each, by the lead on posing and checking (leadAfter_zero)"` requires `leadLeft x y > 1`, which does not follow from `leadLeft x y < leadTaken x y` alone. Fix: add `"As long as experts remain faster at posing and checking,"`.

## Wants more

1. When `01-model` expands the Erdős case (`[TechCrunch26]`, line 58), include the ledger's detail that Neel Somani is also a former quant researcher and formalized the proof using Harmonic, since both bear on how much background and tooling the checking step still requires.
2. Search 15 in `records/searches.md` looked for a 2026 two-task model of AI, expertise, and skill inequality (Garicano, Li, and Wu) that does not appear in `sources/ledger.md`; a brief note in `records/searches.md` or `03-breaks` on why it was left out would close that loop.
3. When `01-model` or `03-breaks` uses `collective_outproduces_iff`, note that multiplying a single person's output by `N` assumes no duplicated problems or coordination overhead among hobbyists.

## Verdict

This is a sharp, readable plan that answers all four required plan questions cleanly, builds and audits its Lean proofs with no extra axioms, matches every M1 number to the raw OpenAlex files, and shows strong scientific honesty in catching the pre-2023 26%/year trend and retracting Claim 3 as first written. It needs one short revision before moving on to fix the milestone summary's overclaims (especially `"people outside universities"` and `"who pulls ahead"`), restore the shared-budget hypothesis on `entry_ignores_taken`, correct line 28's claim that no theorem assumes who is faster, and reconcile line 88 with `records/searches.md`.

SCORE: 84
