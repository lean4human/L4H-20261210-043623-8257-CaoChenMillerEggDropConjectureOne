-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Observer.Budget.CaoChenMillerEggDropRefutation

open D5.S3.Observer.Budget

private def toTrureTuring {d : Nat} {N : Fin d -> Nat} :
    {eggs drops : Nat} -> CaoChenMillerEggDrop.EggStrategy N eggs drops ->
      CaoChenMillerEggDropRefutation.EggStrategy N eggs drops
  | _, _, .stop guess => .stop guess
  | _, _, .drop query broken intact =>
      .drop query (toTrureTuring broken) (toTrureTuring intact)

private theorem prediction_toTrureTuring {d : Nat} {N : Fin d -> Nat} {eggs drops : Nat}
    (strategy : CaoChenMillerEggDrop.EggStrategy N eggs drops)
    (hidden : CaoChenMillerEggDrop.Point N) :
    CaoChenMillerEggDropRefutation.prediction (toTrureTuring strategy) hidden =
      CaoChenMillerEggDrop.prediction strategy hidden := by
  induction strategy with
  | stop guess => rfl
  | @drop eggs drops query broken intact broken_ih intact_ih =>
      have outcome_eq : CaoChenMillerEggDropRefutation.dropOutcome query hidden =
          CaoChenMillerEggDrop.dropOutcome query hidden := rfl
      simp only [toTrureTuring, CaoChenMillerEggDropRefutation.prediction,
        CaoChenMillerEggDrop.prediction, outcome_eq, broken_ih, intact_ih]

theorem wishpool_disproof : Not wishpool_target_prop := by
  intro conjecture
  apply CaoChenMillerEggDropRefutation.result
  intro d k N hd hk hN
  obtain ⟨strategy, correct⟩ := conjecture d k N hd hk hN
  refine ⟨toTrureTuring strategy, ?_⟩
  intro hidden
  exact (prediction_toTrureTuring strategy hidden).trans (correct hidden)
