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
