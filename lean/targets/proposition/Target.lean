import Mathlib

def wishpool_target_prop : Prop :=
  let Payoff := Nat × Nat
  let Convention := Bool × Bool
  let Row := (Payoff × Payoff) × (Payoff × Payoff)
  let fvf : Convention := (false, false)
  let fva : Convention := (false, true)
  let avf : Convention := (true, false)
  let ava : Convention := (true, true)
  let zero : Payoff := (0, 0)
  let zeroRow : Row := ((zero, zero), (zero, zero))
  let readRow : Row → Convention → Payoff := fun row convention =>
    if convention.1 then
      if convention.2 then row.2.2 else row.2.1
    else
      if convention.2 then row.1.2 else row.1.1
  let choose : Convention → Payoff → Payoff → Payoff := fun convention left right =>
    if right.1 < left.1 then left
    else if left.1 < right.1 then right
    else if convention.1 then
      if left.2 ≤ right.2 then left else right
    else
      if right.2 ≤ left.2 then left else right
  let nextRow : List Nat → Nat → List Row → Row := fun subtractions heap table =>
    let legal := subtractions.filter fun step => decide (0 < step ∧ step ≤ heap)
    let entry : Convention → Payoff := fun convention =>
      let candidates := legal.map fun step =>
        let previous := (table[heap - step]?).getD zeroRow
        let continuation := readRow previous (convention.2, convention.1)
        (continuation.2 + step, continuation.1)
      match candidates with
      | [] => zero
      | first :: rest => rest.foldl (choose convention) first
    ((entry fvf, entry fva), (entry avf, entry ava))
  let outcome : List Nat → Convention → Nat → Payoff := fun subtractions convention heap =>
    let table := Nat.rec (motive := fun _ => List Row) []
      (fun index previous => previous ++ [nextRow subtractions index previous]) (heap + 1)
    readRow ((table[heap]?).getD zeroRow) convention
  ∃ (subtractions : List Nat) (heap : Nat),
    subtractions ≠ [] ∧ (∀ step ∈ subtractions, 0 < step) ∧ subtractions.Nodup ∧
      ((outcome subtractions fvf heap).1 < (outcome subtractions avf heap).1 ∨
        (outcome subtractions fvf heap).2 < (outcome subtractions fva heap).2)
