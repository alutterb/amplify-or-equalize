module

public import AmplifyOrEqualize.Steps

/-!
# From a lead to a living

`Steps.lean` compares two people. This file asks what one of them is paid.

The setting. A field has `E` experts, who each need time `s` for one result, and `N` newcomers,
who each need time `t`. Results are interchangeable and sell at one price, so a person's pay is
the price times their own results per unit of time. The price is set by the buyers of results
(funders, employers). Two ways of setting it are covered.

* A fixed budget `M`: the price is `M` divided by the number of results (`pay`).
* Demand of constant elasticity `ε`: at price `p` the buyers want `A * p ^ (-ε)` results, and
  the price is the one at which they want what the field produces (`priceAt`, `payAt`). A fixed
  budget is the case `ε = 1` (`payAt_one`).

The results.

* An expert's pay over a newcomer's is the expert's lead, at any price (`pay_ratio_eq_lead`).
* The field's size in *expert-equivalents* is the experts plus the newcomers divided by the lead
  (`expertEquivalents`). The field's results are that many experts' results (`results_eq`).
* When the experts' time for a result falls from `s` to `s'`, an expert's pay changes by the
  factor `((s / s') ^ (ε - 1) * H / H') ^ (1 / ε)`, where `H` and `H'` are the expert-equivalents
  before and after (`pay_factor`). `(s / s') ^ (ε - 1)` is the room: with that many times as many
  experts and no one else, pay is unchanged (`room_at_unchanged_pay`).
* With the AI of `Steps.lean` and newcomers who were not contributing before, the factor is
  `(speedup ^ (ε - 1) / (1 + N / E / leadAfter)) ^ (1 / ε)` (`expert_pay_change_door`). The lead
  before does not appear. Pay rises exactly when the room exceeds one plus the newcomers per
  expert divided by the lead after (`expert_pay_rises_iff_door`).
* Under a fixed budget the factor is `1 / (1 + N / E / leadAfter)` when the newcomers come in
  (`fixed_budget_door`), and `(1 + N / E / leadBefore) / (1 + N / E / leadAfter)` when they
  were already in (`fixed_budget_both_in`).
* When results get cheaper the buyers spend more exactly when `ε > 1` and less exactly when
  `ε < 1` (`spending_rises_iff`, `spending_falls_iff`).

`PayExamples.lean` puts the write-up's two pairs through these theorems and shows that the
direction of the lead does not fix the direction of pay. `Training.lean` asks whether the
training of a research career still repays.
-/

@[expose] public section

namespace AmplifyOrEqualize

/-! ### Pay as a share of what is spent -/

/-- Results per unit of time from a field: `E` people who each need time `s` for one result and
`N` people who each need time `t`. -/
noncomputable def results (E N s t : ℝ) : ℝ := E / s + N / t

/-- Pay of one of the `E` people under a fixed budget `M`. Each result earns the same price, `M`
divided by the number of results, and the person produces `1 / s` results per unit of time. -/
noncomputable def pay (M E N s t : ℝ) : ℝ := M / results E N s t * (1 / s)

/-- The field's size in expert-equivalents: the `E` experts, plus the `N` newcomers divided by
the experts' lead over them, `t / s`. -/
noncomputable def expertEquivalents (E N s t : ℝ) : ℝ := E + N / (t / s)

/-- The field produces what its expert-equivalents would produce as experts. -/
theorem results_eq {E N s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    results E N s t = expertEquivalents E N s t / s := by
  unfold results expertEquivalents
  field_simp

theorem expertEquivalents_pos {E N s t : ℝ} (hE : 0 < E) (hN : 0 ≤ N) (hs : 0 < s) (ht : 0 < t) :
    0 < expertEquivalents E N s t := by
  unfold expertEquivalents
  positivity

theorem results_pos {E N s t : ℝ} (hE : 0 < E) (hN : 0 ≤ N) (hs : 0 < s) (ht : 0 < t) :
    0 < results E N s t := by
  unfold results
  positivity

/-- Under a fixed budget an expert is paid the budget divided by the expert-equivalents. -/
theorem pay_eq {M E N s t : ℝ} (hE : 0 < E) (hN : 0 ≤ N) (hs : 0 < s) (ht : 0 < t) :
    pay M E N s t = M / expertEquivalents E N s t := by
  have hH := expertEquivalents_pos hE hN hs ht
  unfold pay
  rw [results_eq hs ht]
  field_simp

/-- The pay of everyone adds up to the budget. The newcomers' pay is `pay` with the two groups
swapped. -/
theorem pay_adds_up {M E N s t : ℝ} (hE : 0 < E) (hN : 0 < N) (hs : 0 < s) (ht : 0 < t) :
    E * pay M E N s t + N * pay M N E t s = M := by
  have hQ : 0 < E / s + N / t := by positivity
  have hQ' : N / t + E / s = E / s + N / t := add_comm _ _
  unfold pay results
  rw [hQ']
  field_simp

/-- An expert's pay over a newcomer's is the expert's lead, the ratio of their times turned
over. The budget and the head counts drop out. -/
theorem pay_ratio_eq_lead {M E N s t : ℝ} (hM : 0 < M) (hE : 0 < E) (hN : 0 < N) (hs : 0 < s)
    (ht : 0 < t) : pay M E N s t / pay M N E t s = t / s := by
  have hQ : 0 < E / s + N / t := by positivity
  have hQ' : N / t + E / s = E / s + N / t := add_comm _ _
  unfold pay results
  rw [hQ']
  field_simp

/-- The same at any one price `p`, however it is set. -/
theorem pay_ratio_at_one_price {p s t : ℝ} (hp : 0 < p) (hs : 0 < s) (ht : 0 < t) :
    p * (1 / s) / (p * (1 / t)) = t / s := by
  field_simp

/-- The newcomers together are paid more than half the budget exactly when their number per
expert exceeds the expert's lead over one of them. -/
theorem newcomers_take_most_iff {M E N s t : ℝ} (hM : 0 < M) (hE : 0 < E) (hN : 0 < N)
    (hs : 0 < s) (ht : 0 < t) : M / 2 < N * pay M N E t s ↔ t / s < N / E := by
  have hQ : 0 < N / t + E / s := by positivity
  have h1 : N * pay M N E t s = M * (N / t) / (N / t + E / s) := by
    unfold pay results
    field_simp
  rw [h1, lt_div_iff₀ hQ, div_lt_div_iff₀ hs hE]
  constructor
  · intro h
    have h2 : E / s < N / t := by nlinarith
    rw [div_lt_div_iff₀ hs ht] at h2
    linarith
  · intro h
    have h2 : E / s < N / t := by
      rw [div_lt_div_iff₀ hs ht]
      linarith
    nlinarith

/-- The fixed-budget pay factor, for any change of budget, head counts and times: the change in
the budget times the expert-equivalents before over the expert-equivalents after. -/
theorem fixed_budget_factor {M M' E E' N N' s s' t t' : ℝ} (hM : 0 < M) (hE : 0 < E)
    (hE' : 0 < E') (hN : 0 ≤ N) (hN' : 0 ≤ N') (hs : 0 < s) (hs' : 0 < s') (ht : 0 < t)
    (ht' : 0 < t') :
    pay M' E' N' s' t' / pay M E N s t =
      M' / M * (expertEquivalents E N s t / expertEquivalents E' N' s' t') := by
  have hH := expertEquivalents_pos hE hN hs ht
  have hH' := expertEquivalents_pos hE' hN' hs' ht'
  rw [pay_eq hE hN hs ht, pay_eq hE' hN' hs' ht']
  field_simp

/-- Under a fixed budget an expert's pay is unchanged exactly when the field's size in
expert-equivalents is unchanged. So at unchanged pay each newcomer who comes in takes the place
of one expert divided by the lead: it takes as many newcomers as the lead to displace one
expert. -/
theorem fixed_budget_pay_unchanged_iff {M E E' N N' s s' t t' : ℝ} (hM : 0 < M) (hE : 0 < E)
    (hE' : 0 < E') (hN : 0 ≤ N) (hN' : 0 ≤ N') (hs : 0 < s) (hs' : 0 < s') (ht : 0 < t)
    (ht' : 0 < t') :
    pay M E' N' s' t' = pay M E N s t ↔
      expertEquivalents E' N' s' t' = expertEquivalents E N s t := by
  have hH := expertEquivalents_pos hE hN hs ht
  have hH' := expertEquivalents_pos hE' hN' hs' ht'
  rw [pay_eq hE hN hs ht, pay_eq hE' hN' hs' ht', div_eq_div_iff hH'.ne' hH.ne']
  constructor
  · intro h
    have := mul_left_cancel₀ hM.ne' h
    linarith
  · intro h
    rw [h]

/-! ### When spending responds to the price -/

/-- Demand of constant elasticity `ε`: at price `p` the buyers want `A * p ^ (-ε)` results. This
is the price at which they want exactly `Q`. -/
noncomputable def priceAt (A ε Q : ℝ) : ℝ := (Q / A) ^ (-(1 / ε))

/-- At the price `priceAt A ε Q` the buyers want `Q` results. -/
theorem priceAt_clears {A ε Q : ℝ} (hA : 0 < A) (hε : 0 < ε) (hQ : 0 < Q) :
    A * priceAt A ε Q ^ (-ε) = Q := by
  have hqa : 0 < Q / A := div_pos hQ hA
  unfold priceAt
  rw [← Real.rpow_mul hqa.le]
  have h1 : -(1 / ε) * -ε = 1 := by field_simp
  rw [h1, Real.rpow_one]
  field_simp

/-- Pay of one of the `E` people when the price is set by demand of elasticity `ε`. -/
noncomputable def payAt (A ε E N s t : ℝ) : ℝ := priceAt A ε (results E N s t) * (1 / s)

/-- With elasticity 1 the buyers spend the same amount `A` whatever the price, so pay is that of
a fixed budget `A`. -/
theorem payAt_one (A E N s t : ℝ) : payAt A 1 E N s t = pay A E N s t := by
  unfold payAt pay priceAt
  rw [show -(1 / (1 : ℝ)) = -1 by norm_num, Real.rpow_neg_one, inv_div]

theorem payAt_pos {A ε E N s t : ℝ} (hA : 0 < A) (hE : 0 < E) (hN : 0 ≤ N) (hs : 0 < s)
    (ht : 0 < t) : 0 < payAt A ε E N s t := by
  have hQ := results_pos hE hN hs ht
  unfold payAt priceAt
  have := Real.rpow_pos_of_pos (div_pos hQ hA) (-(1 / ε))
  positivity

/-- The algebra of the pay factor: `g` is the experts' speed-up and `u` the change in results. -/
theorem rpow_room {g u ε : ℝ} (hg : 0 < g) (hu : 0 < u) (hε : 0 < ε) :
    u ^ (-(1 / ε)) * g = (g ^ ε / u) ^ (1 / ε) := by
  rw [Real.div_rpow (Real.rpow_nonneg hg.le ε) hu.le, ← Real.rpow_mul hg.le,
    mul_one_div_cancel hε.ne', Real.rpow_one, Real.rpow_neg hu.le]
  ring

/-- The pay factor. When the experts' time for one result goes from `s` to `s'`, and the field
goes from `H` to `H'` expert-equivalents, an expert's pay is multiplied by
`((s / s') ^ (ε - 1) * H / H') ^ (1 / ε)`. -/
theorem pay_factor {A ε E E' N N' s s' t t' : ℝ} (hA : 0 < A) (hε : 0 < ε) (hE : 0 < E)
    (hE' : 0 < E') (hN : 0 ≤ N) (hN' : 0 ≤ N') (hs : 0 < s) (hs' : 0 < s') (ht : 0 < t)
    (ht' : 0 < t') :
    payAt A ε E' N' s' t' / payAt A ε E N s t =
      ((s / s') ^ (ε - 1) * (expertEquivalents E N s t / expertEquivalents E' N' s' t')) ^
        (1 / ε) := by
  have hH := expertEquivalents_pos hE hN hs ht
  have hH' := expertEquivalents_pos hE' hN' hs' ht'
  have hQ := results_pos hE hN hs ht
  have hQ' := results_pos hE' hN' hs' ht'
  have hg : 0 < s / s' := div_pos hs hs'
  -- The change in results.
  set u := results E' N' s' t' / results E N s t with hu
  have hupos : 0 < u := div_pos hQ' hQ
  have hprice : priceAt A ε (results E' N' s' t') / priceAt A ε (results E N s t) =
      u ^ (-(1 / ε)) := by
    unfold priceAt
    rw [← Real.div_rpow (div_pos hQ' hA).le (div_pos hQ hA).le]
    congr 1
    rw [hu]
    field_simp
  have hpos : 0 < priceAt A ε (results E N s t) := by
    unfold priceAt
    exact Real.rpow_pos_of_pos (div_pos hQ hA) _
  have h1 : payAt A ε E' N' s' t' / payAt A ε E N s t = u ^ (-(1 / ε)) * (s / s') := by
    rw [← hprice]
    unfold payAt
    field_simp
  have h2 : (s / s') ^ (ε - 1) * (expertEquivalents E N s t / expertEquivalents E' N' s' t') =
      (s / s') ^ ε / u := by
    rw [Real.rpow_sub_one hg.ne', hu, results_eq hs ht, results_eq hs' ht']
    field_simp
  rw [h1, h2, rpow_room hg hupos hε]

/-- The room. If the experts become `s / s'` times as fast, the field can carry
`(s / s') ^ (ε - 1)` times as many of them, and no one else, at unchanged pay. That is more
experts when demand is elastic (`ε > 1`) and fewer when it is not. -/
theorem room_at_unchanged_pay {A ε E s s' t t' : ℝ} (hA : 0 < A) (hε : 0 < ε) (hE : 0 < E)
    (hs : 0 < s) (hs' : 0 < s') (ht : 0 < t) (ht' : 0 < t') :
    payAt A ε (E * (s / s') ^ (ε - 1)) 0 s' t' = payAt A ε E 0 s t := by
  have hr : 0 < (s / s') ^ (ε - 1) := Real.rpow_pos_of_pos (div_pos hs hs') _
  have hE' : 0 < E * (s / s') ^ (ε - 1) := mul_pos hE hr
  have h := pay_factor (N := 0) (N' := 0) (t := t) (t' := t') hA hε hE hE' le_rfl le_rfl hs hs'
    ht ht'
  have h1 : (s / s') ^ (ε - 1) * (expertEquivalents E 0 s t /
      expertEquivalents (E * (s / s') ^ (ε - 1)) 0 s' t') = 1 := by
    unfold expertEquivalents
    simp only [zero_div, add_zero]
    field_simp
  rw [h1, Real.one_rpow] at h
  have hp := payAt_pos (ε := ε) hA hE le_rfl hs ht
  field_simp at h
  linarith

/-! ### With the AI of `Steps.lean` -/

/-- How many times faster a person becomes with the AI at machine time `m`. -/
noncomputable def speedup (m : ℝ) (p : Person) : ℝ := p.timeBefore / p.timeAfter m

/-- The door case. `E` experts like `x` have the field to themselves before. With the AI, `N`
newcomers like `y` contribute as well. An expert's pay is multiplied by
`(speedup ^ (ε - 1) / (1 + N / E / leadAfter)) ^ (1 / ε)`. The lead before does not appear. -/
theorem expert_pay_change_door {A ε E N m : ℝ} (hA : 0 < A) (hε : 0 < ε) (hE : 0 < E)
    (hN : 0 ≤ N) (hm : 0 ≤ m) (x y : Person) :
    payAt A ε E N (x.timeAfter m) (y.timeAfter m) / payAt A ε E 0 x.timeBefore y.timeBefore =
      (speedup m x ^ (ε - 1) / (1 + N / E / leadAfter m x y)) ^ (1 / ε) := by
  have hs := x.timeBefore_pos
  have ht := y.timeBefore_pos
  have hs' := x.timeAfter_pos hm
  have ht' := y.timeAfter_pos hm
  rw [pay_factor hA hε hE hE le_rfl hN hs hs' ht ht']
  congr 1
  unfold expertEquivalents speedup leadAfter
  simp only [zero_div, add_zero]
  field_simp

/-- In the door case an expert's pay rises exactly when the room, `speedup ^ (ε - 1)`, exceeds
one plus the newcomers per expert divided by the lead after. -/
theorem expert_pay_rises_iff_door {A ε E N m : ℝ} (hA : 0 < A) (hε : 0 < ε) (hE : 0 < E)
    (hN : 0 ≤ N) (hm : 0 ≤ m) (x y : Person) :
    payAt A ε E 0 x.timeBefore y.timeBefore < payAt A ε E N (x.timeAfter m) (y.timeAfter m) ↔
      1 + N / E / leadAfter m x y < speedup m x ^ (ε - 1) := by
  have hp := payAt_pos (ε := ε) hA hE le_rfl x.timeBefore_pos y.timeBefore_pos
  have hL : 0 < leadAfter m x y := div_pos (y.timeAfter_pos hm) (x.timeAfter_pos hm)
  have hc : 0 < 1 + N / E / leadAfter m x y := by positivity
  have hr : 0 < speedup m x ^ (ε - 1) :=
    Real.rpow_pos_of_pos (div_pos x.timeBefore_pos (x.timeAfter_pos hm)) _
  rw [← one_lt_div hp, expert_pay_change_door hA hε hE hN hm,
    Real.one_lt_rpow_iff_of_pos (div_pos hr hc), one_lt_div hc]
  constructor
  · rintro (⟨h, -⟩ | ⟨-, h⟩)
    · exact h
    · exact absurd h (not_lt.mpr (one_div_pos.mpr hε).le)
  · intro h
    exact Or.inl ⟨h, one_div_pos.mpr hε⟩

/-- Under a fixed budget, when the newcomers come in, an expert's pay is divided by one plus the
newcomers per expert divided by the lead after. The speed-up drops out as well. -/
theorem fixed_budget_door {M E N m : ℝ} (hM : 0 < M) (hE : 0 < E) (hN : 0 ≤ N) (hm : 0 ≤ m)
    (x y : Person) :
    pay M E N (x.timeAfter m) (y.timeAfter m) / pay M E 0 x.timeBefore y.timeBefore =
      1 / (1 + N / E / leadAfter m x y) := by
  have hs := x.timeBefore_pos
  have ht := y.timeBefore_pos
  have hs' := x.timeAfter_pos hm
  have ht' := y.timeAfter_pos hm
  rw [fixed_budget_factor hM hE hE le_rfl hN hs hs' ht ht']
  unfold expertEquivalents leadAfter
  simp only [zero_div, add_zero]
  field_simp

/-- Under a fixed budget, when the same `N` newcomers contribute before and after, an expert's
pay is multiplied by `(1 + N / E / leadBefore) / (1 + N / E / leadAfter)`. -/
theorem fixed_budget_both_in {M E N m : ℝ} (hM : 0 < M) (hE : 0 < E) (hN : 0 ≤ N) (hm : 0 ≤ m)
    (x y : Person) :
    pay M E N (x.timeAfter m) (y.timeAfter m) / pay M E N x.timeBefore y.timeBefore =
      (1 + N / E / leadBefore x y) / (1 + N / E / leadAfter m x y) := by
  have hs := x.timeBefore_pos
  have ht := y.timeBefore_pos
  have hs' := x.timeAfter_pos hm
  have ht' := y.timeAfter_pos hm
  rw [fixed_budget_factor hM hE hE hN hN hs hs' ht ht']
  unfold expertEquivalents leadAfter leadBefore
  field_simp

/-- So under a fixed budget, with the same newcomers in before and after, an expert's pay falls
exactly when the lead narrows. This is the one case in which the direction of the lead fixes the
direction of pay. -/
theorem fixed_budget_pay_falls_iff_lead_narrows {M E N m : ℝ} (hM : 0 < M) (hE : 0 < E)
    (hN : 0 < N) (hm : 0 ≤ m) (x y : Person) :
    pay M E N (x.timeAfter m) (y.timeAfter m) < pay M E N x.timeBefore y.timeBefore ↔
      leadAfter m x y < leadBefore x y := by
  have hs := x.timeBefore_pos
  have ht := y.timeBefore_pos
  have hs' := x.timeAfter_pos hm
  have ht' := y.timeAfter_pos hm
  have hp : 0 < pay M E N x.timeBefore y.timeBefore := by
    rw [pay_eq hE hN.le hs ht]
    exact div_pos hM (expertEquivalents_pos hE hN.le hs ht)
  have hL : 0 < leadBefore x y := div_pos ht hs
  have hL' : 0 < leadAfter m x y := div_pos ht' hs'
  have hc' : 0 < 1 + N / E / leadAfter m x y := by positivity
  have hn : 0 < N / E := div_pos hN hE
  rw [← div_lt_one hp, fixed_budget_both_in hM hE hN.le hm, div_lt_one hc', add_lt_add_iff_left,
    div_lt_div_iff_of_pos_left hn hL hL']

/-- When the lead narrows in that case, the expert's pay does not fall below the fraction
`leadAfter / leadBefore` of what it was. -/
theorem fixed_budget_both_in_bound {M E N m : ℝ} (hM : 0 < M) (hE : 0 < E) (hN : 0 ≤ N)
    (hm : 0 ≤ m) (x y : Person) (h : leadAfter m x y ≤ leadBefore x y) :
    leadAfter m x y / leadBefore x y ≤
      pay M E N (x.timeAfter m) (y.timeAfter m) / pay M E N x.timeBefore y.timeBefore := by
  have hL : 0 < leadBefore x y := div_pos y.timeBefore_pos x.timeBefore_pos
  have hL' : 0 < leadAfter m x y := div_pos (y.timeAfter_pos hm) (x.timeAfter_pos hm)
  have hn : 0 ≤ N / E := div_nonneg hN hE.le
  have hc' : 0 < 1 + N / E / leadAfter m x y := by positivity
  rw [fixed_budget_both_in hM hE hN hm, div_le_div_iff₀ hL hc']
  have h1 : leadAfter m x y * (1 + N / E / leadAfter m x y) = leadAfter m x y + N / E := by
    field_simp
  have h2 : (1 + N / E / leadBefore x y) * leadBefore x y = leadBefore x y + N / E := by
    field_simp
  rw [h1, h2]
  linarith

/-- The newcomer's side of the same case. A newcomer's pay is multiplied by
`(N / E + leadBefore) / (N / E + leadAfter)`: it rises when the lead narrows and falls when the
lead widens. -/
theorem newcomer_fixed_budget_both_in {M E N m : ℝ} (hM : 0 < M) (hE : 0 < E) (hN : 0 < N)
    (hm : 0 ≤ m) (x y : Person) :
    pay M N E (y.timeAfter m) (x.timeAfter m) / pay M N E y.timeBefore x.timeBefore =
      (N / E + leadBefore x y) / (N / E + leadAfter m x y) := by
  have hs := x.timeBefore_pos
  have ht := y.timeBefore_pos
  have hs' := x.timeAfter_pos hm
  have ht' := y.timeAfter_pos hm
  rw [fixed_budget_factor hM hN hN hE.le hE.le ht ht' hs hs']
  unfold expertEquivalents leadAfter leadBefore
  field_simp

/-- The door case written as two factors: the expert's own speed-up to the power `1 - 1 / ε`,
times the crowding to the power `-(1 / ε)`. -/
theorem pay_factor_two_parts {g c ε : ℝ} (hg : 0 < g) (hc : 0 < c) (hε : 0 < ε) :
    (g ^ (ε - 1) / c) ^ (1 / ε) = g ^ (1 - 1 / ε) * c ^ (-(1 / ε)) := by
  rw [Real.div_rpow (Real.rpow_nonneg hg.le _) hc.le, ← Real.rpow_mul hg.le,
    Real.rpow_neg hc.le, div_eq_mul_inv]
  congr 2
  field_simp

/-- With no newcomers, an expert whom the AI makes faster is paid more exactly when demand is
elastic, `ε > 1`. -/
theorem expert_pay_rises_alone_iff {A ε E m : ℝ} (hA : 0 < A) (hε : 0 < ε) (hE : 0 < E)
    (hm : 0 ≤ m) (x y : Person) (hfast : 1 < speedup m x) :
    payAt A ε E 0 x.timeBefore y.timeBefore < payAt A ε E 0 (x.timeAfter m) (y.timeAfter m) ↔
      1 < ε := by
  rw [expert_pay_rises_iff_door hA hε hE le_rfl hm]
  simp only [zero_div, add_zero]
  rw [Real.one_lt_rpow_iff_of_pos (by linarith)]
  constructor
  · rintro (⟨-, h⟩ | ⟨h, -⟩)
    · linarith
    · linarith
  · intro h
    exact Or.inl ⟨hfast, by linarith⟩

/-- The room is more than one, so the field can carry more experts at the old pay, exactly when
demand is elastic. This needs experts whom the AI makes faster. -/
theorem room_gt_one_iff {g ε : ℝ} (hg : 1 < g) : 1 < g ^ (ε - 1) ↔ 1 < ε := by
  rw [Real.one_lt_rpow_iff_of_pos (by linarith)]
  constructor
  · rintro (⟨-, h⟩ | ⟨h, -⟩) <;> linarith
  · intro h
    exact Or.inl ⟨hg, by linarith⟩

/-! ### What the buyers spend -/

/-- What the buyers spend at price `p`: the price times the `A * p ^ (-ε)` results they want. -/
noncomputable def spending (A ε p : ℝ) : ℝ := p * (A * p ^ (-ε))

theorem spending_eq {A ε p : ℝ} (hp : 0 < p) : spending A ε p = A * p ^ (1 - ε) := by
  unfold spending
  rw [sub_eq_add_neg, Real.rpow_add hp, Real.rpow_one]
  ring

/-- When results get cheaper, from `p` to `p'`, the buyers spend more exactly when demand is
elastic, `ε > 1`. -/
theorem spending_rises_iff {A ε p p' : ℝ} (hA : 0 < A) (hp' : 0 < p') (h : p' < p) :
    spending A ε p < spending A ε p' ↔ 1 < ε := by
  rw [spending_eq (hp'.trans h), spending_eq hp']
  constructor
  · intro hlt
    by_contra hε
    have h1 : p' ^ (1 - ε) ≤ p ^ (1 - ε) :=
      Real.rpow_le_rpow hp'.le h.le (by linarith [not_lt.mp hε])
    have h2 := mul_le_mul_of_nonneg_left h1 hA.le
    linarith
  · intro hε
    exact mul_lt_mul_of_pos_left (Real.rpow_lt_rpow_of_neg hp' h (by linarith)) hA

/-- And they spend less exactly when demand is inelastic, `ε < 1`. -/
theorem spending_falls_iff {A ε p p' : ℝ} (hA : 0 < A) (hp' : 0 < p') (h : p' < p) :
    spending A ε p' < spending A ε p ↔ ε < 1 := by
  rw [spending_eq (hp'.trans h), spending_eq hp']
  constructor
  · intro hlt
    by_contra hε
    have h1 : p ^ (1 - ε) ≤ p' ^ (1 - ε) :=
      Real.rpow_le_rpow_of_nonpos hp' h.le (by linarith [not_lt.mp hε])
    have h2 := mul_le_mul_of_nonneg_left h1 hA.le
    linarith
  · intro hε
    exact mul_lt_mul_of_pos_left (Real.rpow_lt_rpow hp'.le h (by linarith)) hA

end AmplifyOrEqualize
