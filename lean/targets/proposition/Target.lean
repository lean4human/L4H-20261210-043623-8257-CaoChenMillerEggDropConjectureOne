import Mathlib.Analysis.SpecialFunctions.Pow.Real

open scoped BigOperators

/-- Hidden coordinates use zero-based indices, so the physical coordinate is one more. -/
abbrev CaoChenMillerEggDrop.Point {d : Nat} (N : Fin d -> Nat) := forall i, Fin (N i)

/-- Each query coordinate ranges from zero through the corresponding side length. -/
abbrev CaoChenMillerEggDrop.Query {d : Nat} (N : Fin d -> Nat) := forall i, Fin (N i + 1)

/-- The outcome is one for intact and zero for broken. -/
noncomputable def CaoChenMillerEggDrop.dropOutcome {d : Nat} {N : Fin d -> Nat}
    (query : CaoChenMillerEggDrop.Query N) (hidden : CaoChenMillerEggDrop.Point N) : Fin 2 :=
  if forall i, (query i).val <= (hidden i).val then 1 else 0

/-- A strategy uses the available eggs and at most the specified number of drops. -/
inductive CaoChenMillerEggDrop.EggStrategy {d : Nat} (N : Fin d -> Nat) : Nat -> Nat -> Type
  | stop {eggs drops : Nat} (guess : CaoChenMillerEggDrop.Point N) : CaoChenMillerEggDrop.EggStrategy N eggs drops
  | drop {eggs drops : Nat} (query : CaoChenMillerEggDrop.Query N)
      (broken : CaoChenMillerEggDrop.EggStrategy N eggs drops)
      (intact : CaoChenMillerEggDrop.EggStrategy N (eggs + 1) drops) :
      CaoChenMillerEggDrop.EggStrategy N (eggs + 1) (drops + 1)

/-- Follow the observed outcomes to the strategy's final guess. -/
noncomputable def CaoChenMillerEggDrop.prediction {d : Nat} {N : Fin d -> Nat} :
    {eggs drops : Nat} -> CaoChenMillerEggDrop.EggStrategy N eggs drops ->
      CaoChenMillerEggDrop.Point N -> CaoChenMillerEggDrop.Point N
  | _, _, .stop guess, _ => guess
  | _, _, .drop query broken intact, hidden =>
      if CaoChenMillerEggDrop.dropOutcome query hidden = 0 then
        CaoChenMillerEggDrop.prediction broken hidden
      else
        CaoChenMillerEggDrop.prediction intact hidden

/-- Every possible hidden point must be recovered exactly. -/
def CaoChenMillerEggDrop.Correct {d : Nat} {N : Fin d -> Nat} {eggs drops : Nat}
    (strategy : CaoChenMillerEggDrop.EggStrategy N eggs drops) : Prop :=
  forall hidden, CaoChenMillerEggDrop.prediction strategy hidden = hidden

/-- The budget from Conjecture 1, using a real power and a natural ceiling. -/
noncomputable def CaoChenMillerEggDrop.paperBound (d k : Nat) (N : Fin d -> Nat) : Nat :=
  Nat.ceil
    (((k - d + 1 : Nat) : Real) *
      Real.rpow (∑ i, (N i : Real))
        (((k - d + 1 : Nat) : Real)⁻¹))

/-- The existence assertion implied by the paper's recursive strategy conjecture. -/
def wishpool_target_prop : Prop :=
  forall (d k : Nat) (N : Fin d -> Nat),
    1 <= d -> d <= k -> (forall i, 0 < N i) ->
      exists strategy : CaoChenMillerEggDrop.EggStrategy N k (CaoChenMillerEggDrop.paperBound d k N),
        CaoChenMillerEggDrop.Correct strategy
