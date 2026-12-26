import LLCGLFormulation

/-!
A direct presentation of the Harris–Taylor conditions. Every input pair on
the automorphic side is quantified here, with no inverse maps in the predicate.
Only the statement closure is imported.
-/

noncomputable section
namespace LLCGLAudit
open Langlands Langlands.Correspondence Langlands.LocalFactor
open Langlands.LocalFactor.CommonClosure Polynomial

universe uF uP uA
variable {p : ℕ} [Fact p.Prime] (F : PadicField.{uF} p)

/-- The five compatibilities in the direction π ↦ rec(π).
Rank one, pairs, twists, central characters and duals are in that order. -/
def DirectConditions (R : RecFamily.{uF,uP,uA} F) : Prop :=
  ∃ e : ReciprocityCandidate F, IsGeometricReciprocity F e ∧
    (∀ χ : QuasiCharacter F, ∃ π : AutomorphicClass F 1,
      IsRankOneCharacter F χ π ∧
      IsRankOneParameterCharacter F (weilCharacter F e χ) (R 1 π)) ∧
    (∃ (ec : ReciprocityFamily F) (ε : NonabelianSystem.Assignment.{uF,uP} F)
      (hε : NonabelianSystem.IsSystem F ec ε),
      IsBaseReciprocity F e ec ∧
      ∀ (ψ : NontrivialAdditiveCharacter F) (r t : ℕ)
        (π : AutomorphicClass F r.succPNat) (σ : AutomorphicClass F t.succPNat),
        (∃ ν, IsSelfDualMeasure F ψ ν) ∧
        ∀ ν, IsSelfDualMeasure F ψ ν →
          (∃ P : ℂ[X], IsAutomorphicPairLPolynomial F ψ ν π σ P ∧
            arithmeticPairLFactor F (parameterForget F (R _ π)) (parameterForget F (R _ σ)) =
              (algebraMap ℂ[X] (RatFunc ℂ) P)⁻¹) ∧
          ∃ a : ℂˣ × ℤ, IsAutomorphicPairEpsilonFactor F ψ ν π σ a ∧
            IsArithmeticPairEpsilonFactor F ec ε hε ψ (parameterForget F (R _ π))
              (parameterForget F (R _ σ)) a.1 a.2) ∧
    (∀ n (π : AutomorphicClass F n) (χ : QuasiCharacter F),
      ∃ τ : AutomorphicClass F n, IsCharacterTwist F χ π τ ∧
        WeilDeligneRepresentation.ParameterRelations.IsTwistOf
          (weilCharacter F e χ) (R n π) (R n τ)) ∧
    (∀ n (π : AutomorphicClass F n) (w : Weil.Local.localWeilGroup F),
      CentralActsBy F π (reciprocityHom F e w) (parameterDeterminant F (R n π) w)) ∧
    (∀ n (π : AutomorphicClass F n), ∃ τ : AutomorphicClass F n,
      IsSmoothDual F π τ ∧
      WeilDeligneRepresentation.ParameterRelations.IsDualOf (R n π) (R n τ))

/-- Push the quantifiers across the rankwise equivalences in both directions.
The witnesses on the two sides of a pair comparison use the same measure. -/
theorem direct_iff (R : RecFamily.{uF,uP,uA} F) :
    DirectConditions F R ↔ Conditions F (fromRec F R) := by
  unfold DirectConditions Conditions fromRec
  constructor
  · rintro ⟨e, he, hone, ⟨ec, ε, hε, hbase, hp⟩, htw, hdet, hd⟩
    refine ⟨?_, e, he, ?_, ?_, ?_, ?_, ec, ε, hε, hbase, ?_⟩
    · intro n D
      obtain ⟨τ, hτ, hD⟩ := hd n ((R n).symm D)
      rw [Equiv.apply_symm_apply] at hD
      exact ⟨R n τ, hD, by rw [Equiv.symm_apply_apply]; exact hτ⟩
    · intro χ
      obtain ⟨π, hπ, hD⟩ := hone χ
      exact ⟨R 1 π, hD, by rw [Equiv.symm_apply_apply]; exact hπ⟩
    · intro n D w
      have h := hdet n ((R n).symm D) w
      rw [Equiv.apply_symm_apply] at h
      exact h
    · intro n D χ
      obtain ⟨τ, hτ, hD⟩ := htw n ((R n).symm D) χ
      rw [Equiv.apply_symm_apply] at hD
      exact ⟨R n τ, hD, by rw [Equiv.symm_apply_apply]; exact hτ⟩
    · intro ψ r t D E
      have h := hp ψ r t ((R _).symm D) ((R _).symm E)
      simp only [Equiv.apply_symm_apply] at h
      exact ⟨h.1, fun ν hν => (h.2 ν hν).1⟩
    · intro ψ r t D E
      have h := hp ψ r t ((R _).symm D) ((R _).symm E)
      simp only [Equiv.apply_symm_apply] at h
      exact ⟨h.1, fun ν hν => (h.2 ν hν).2⟩
  · rintro ⟨hd, e, he, hone, hdet, htw, hL, ec, ε, hε, hbase, hE⟩
    refine ⟨e, he, ?_, ⟨ec, ε, hε, hbase, ?_⟩, ?_, ?_, ?_⟩
    · intro χ
      obtain ⟨D, hD, hπ⟩ := hone χ
      exact ⟨(R 1).symm D, hπ, by rw [Equiv.apply_symm_apply]; exact hD⟩
    · intro ψ r t π σ
      have hl := hL ψ r t (R _ π) (R _ σ)
      have ha := hE ψ r t (R _ π) (R _ σ)
      simp only [Equiv.symm_apply_apply] at hl ha
      exact ⟨hl.1, fun ν hν => ⟨hl.2 ν hν, ha.2 ν hν⟩⟩
    · intro n π χ
      obtain ⟨E, hD, hτ⟩ := htw n (R n π) χ
      rw [Equiv.symm_apply_apply] at hτ
      exact ⟨(R n).symm E, hτ, by rw [Equiv.apply_symm_apply]; exact hD⟩
    · intro n π w
      have h := hdet n (R n π) w
      rw [Equiv.symm_apply_apply] at h
      exact h
    · intro n π
      obtain ⟨E, hD, hτ⟩ := hd n (R n π)
      rw [Equiv.symm_apply_apply] at hτ
      exact ⟨(R n).symm E, hτ, by rw [Equiv.apply_symm_apply]; exact hD⟩

theorem direct_formulation :
    FullCorrespondenceExistsUnique.{uF,uP,uA} F ↔
    ∃! R : RecFamily.{uF,uP,uA} F, DirectConditions F R := by
  rw [change_direction F]
  simp only [direct_iff]

#print axioms LLCGLAudit.direct_formulation
end LLCGLAudit
