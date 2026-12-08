import AmplifyOrEqualize
import Lean.Elab.Command
import Lean.Util.CollectAxioms

/-!
# Axiom audit

Lean checks every proof when the project is built. This file adds one more check: that no proof
was left unfinished and no axiom was added. Building it fails unless every declaration in
`AmplifyOrEqualize` depends only on Lean's three standard axioms, `propext`, `Classical.choice`
and `Quot.sound`. An unfinished proof (`sorry`) would show up here as the axiom `sorryAx`.

The file contains no mathematics. Part 1 runs the check over every declaration. Part 2 prints the
axioms of each theorem the write-up names, so they appear in the build log.
-/

open Lean Elab Command

/-- `#assert_standard_axioms` fails unless every declaration in a module named
`AmplifyOrEqualize.*` depends only on `propext`, `Classical.choice` and `Quot.sound`. -/
elab "#assert_standard_axioms" : command => do
  let env ← getEnv
  let allowed : List Name := [``propext, ``Classical.choice, ``Quot.sound]
  -- Collect every declaration that comes from a module of this project.
  let names := env.constants.fold (init := (#[] : Array Name)) fun acc name _ =>
    match env.getModuleIdxFor? name with
    | some idx =>
      if (`AmplifyOrEqualize).isPrefixOf env.header.moduleNames[idx.toNat]! then acc.push name
      else acc
    | none => acc
  -- Ask Lean which axioms each one depends on, and keep any that are not allowed.
  let mut bad : Array MessageData := #[]
  for name in names do
    let axioms ← liftCoreM <| collectAxioms name
    let extra := axioms.filter fun a => !allowed.contains a
    unless extra.isEmpty do
      bad := bad.push m!"{name} depends on {extra.toList}"
  if names.isEmpty then
    throwError "axiom audit: found no declaration to check"
  unless bad.isEmpty do
    throwError "axiom audit failed:\n{MessageData.joinSep bad.toList "\n"}"
  logInfo m!"axiom audit: {names.size} declarations checked, all depend only on {allowed}"

/-! ### Part 1: every declaration of the project -/

#assert_standard_axioms

/-! ### Part 2: the theorems the write-up names -/

open AmplifyOrEqualize

-- The AI makes no one slower.
#print axioms timeAfter_lt_timeBefore

-- What the lead is, before and with the AI.
#print axioms leadBefore_eq_output_ratio
#print axioms leadAfter_eq_output_ratio
#print axioms leadBefore_eq_weighted
#print axioms leadBefore_between
#print axioms leadAfter_eq_weighted
#print axioms leadAfter_zero

-- When the lead widens and when it narrows.
#print axioms lead_widens_iff
#print axioms lead_widens_iff_share
#print axioms lead_narrows_iff
#print axioms lead_same_iff
#print axioms lead_widens_iff_of_machine_time
#print axioms lead_widens_of_less_machine_time
#print axioms leadAfter_eq_one_of_left_eq
#print axioms gap_widens_while_lead_narrows
#print axioms lead_widens_of_taken_eq
#print axioms gap_formula
#print axioms gap_widens_of_taken_eq

-- Who gets in.
#print axioms entry_ignores_taken
#print axioms not_contributesAfter_of_left_gt
#print axioms contributesAfter_of_left_lt
#print axioms door_opens_and_lead_widens
#print axioms example_numbers
#print axioms example_step_leads
#print axioms example_amplifying_numbers
#print axioms lead_narrows_gap_widens_door_opens
#print axioms collective_outproduces_iff

-- What changes when an assumption is dropped.
#print axioms leadAfterAccess_self
#print axioms unequal_access_makes_a_lead
#print axioms machine_time_can_reverse
#print axioms quality_ratio_never_widens
#print axioms product_criterion_fails
#print axioms quality_ratio_can_widen
#print axioms quality_ratio_of_floor_ge

-- From a lead to a living: what an expert is paid.
#print axioms results_eq
#print axioms pay_eq
#print axioms pay_adds_up
#print axioms pay_ratio_eq_lead
#print axioms newcomers_take_most_iff
#print axioms fixed_budget_factor
#print axioms priceAt_clears
#print axioms payAt_one
#print axioms rpow_room
#print axioms pay_factor
#print axioms room_at_unchanged_pay
#print axioms expert_pay_change_door
#print axioms expert_pay_rises_iff_door
#print axioms fixed_budget_door
#print axioms fixed_budget_both_in
#print axioms fixed_budget_pay_falls_iff_lead_narrows
#print axioms example_speedup
#print axioms example_fixed_budget
#print axioms example_elastic
#print axioms example_inelastic
#print axioms lead_narrows_pay_rises
#print axioms lead_widens_pay_falls
#print axioms training_repays_iff
#print axioms training_repays_in_research_iff
#print axioms career_repays_iff
#print axioms fixed_budget_margin
#print axioms crowd_is_results_ratio
#print axioms fixed_budget_pay_unchanged_iff
#print axioms fixed_budget_both_in_bound
#print axioms newcomer_fixed_budget_both_in
#print axioms pay_factor_two_parts
#print axioms expert_pay_rises_alone_iff
#print axioms example_amplifying_pay
#print axioms tolerable_newcomers
#print axioms career_repays_door_iff
#print axioms pay_ratio_at_one_price
#print axioms breakEven_undiscounted
#print axioms room_gt_one_iff
#print axioms career_repays_fixed_budget_door_iff
#print axioms career_repays_fixed_budget_door_zero_iff
#print axioms training_repays_with_ai_iff
#print axioms spending_rises_iff
#print axioms spending_falls_iff
#print axioms galaxy_scenarios
#print axioms fixed_budget_door_discount
#print axioms discount_softens
#print axioms pay_ring_fenced
#print axioms free_results_clear
#print axioms ai_price_lowers_pay
#print axioms line_demand_depends_on_size
#print axioms career_repays_outside_iff
#print axioms netPay_share
#print axioms newcomer_living_iff
