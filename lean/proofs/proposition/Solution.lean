-- trureturing-ref: 535a61d9363636db5c5fc9d172ae6101e76f057a
import Target
import D5.S3.Quantum.Divergence.ConditionalHockeyStickOrthogonalReduction

open D5.S3.Quantum.Foundation.FiniteStateChannel
open D5.S3.Quantum.Divergence.ConditionalHockeyStickOrthogonalReduction

theorem wishpool_solution : wishpool_target_prop := by
  intro A B _ _ _ _ Φ htrace γ hγ
  let N : QuantumChannel A B := ⟨Φ, htrace⟩
  change sSup (insert 0 (ratios N γ false)) = sSup (insert 0 (ratios N γ true))
  exact congrArg (fun s : Set ℝ => sSup (insert 0 s)) ((result A B N).1 γ hγ)
