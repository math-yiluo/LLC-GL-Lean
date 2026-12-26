import Langlands.Correspondence.FullSpecification

/-!
The same existence-and-uniqueness statement with the arrows reversed.
This also spells out the placement of reciprocity, local constants, ranks,
characters, measures, and pair-factor witnesses. No existence theorem is
imported here. The last equivalence is a statement-level check.
-/

noncomputable section
namespace LLCGLAudit
open Langlands Langlands.Correspondence Langlands.LocalFactor
open Langlands.LocalFactor.CommonClosure Polynomial

universe uF uP uA
variable {p : ℕ} [Fact p.Prime] (F : PadicField.{uF} p)

def Conditions (c : FullMap.{uF,uP,uA} F) : Prop :=
  (∀ n (D : WeilDeligneClass F n), ∃ E : WeilDeligneClass F n,
    WeilDeligneRepresentation.ParameterRelations.IsDualOf D E ∧
    IsSmoothDual F (c n D) (c n E)) ∧
  ∃ e : ReciprocityCandidate F, IsGeometricReciprocity F e ∧
    (∀ χ : QuasiCharacter F, ∃ D : WeilDeligneClass F 1,
      IsRankOneParameterCharacter F (weilCharacter F e χ) D ∧
      IsRankOneCharacter F χ (c 1 D)) ∧
    (∀ n D (w : Weil.Local.localWeilGroup F),
      CentralActsBy F (c n D) (reciprocityHom F e w) (parameterDeterminant F D w)) ∧
    (∀ n (D : WeilDeligneClass F n) (χ : QuasiCharacter F),
      ∃ E : WeilDeligneClass F n,
        WeilDeligneRepresentation.ParameterRelations.IsTwistOf (weilCharacter F e χ) D E ∧
        IsCharacterTwist F χ (c n D) (c n E)) ∧
    (∀ (ψ : NontrivialAdditiveCharacter F) (r t : ℕ)
        (D : WeilDeligneClass F r.succPNat) (E : WeilDeligneClass F t.succPNat),
      (∃ ν, IsSelfDualMeasure F ψ ν) ∧
      ∀ ν, IsSelfDualMeasure F ψ ν →
        ∃ P : ℂ[X], IsAutomorphicPairLPolynomial F ψ ν (c _ D) (c _ E) P ∧
          arithmeticPairLFactor F (parameterForget F D) (parameterForget F E) =
            (algebraMap ℂ[X] (RatFunc ℂ) P)⁻¹) ∧
    ∃ (ec : ReciprocityFamily F) (ε : NonabelianSystem.Assignment.{uF,uP} F)
      (hε : NonabelianSystem.IsSystem F ec ε),
      IsBaseReciprocity F e ec ∧
      ∀ (ψ : NontrivialAdditiveCharacter F) (r t : ℕ)
        (D : WeilDeligneClass F r.succPNat) (E : WeilDeligneClass F t.succPNat),
        (∃ ν, IsSelfDualMeasure F ψ ν) ∧
        ∀ ν, IsSelfDualMeasure F ψ ν →
          ∃ a : ℂˣ × ℤ, IsAutomorphicPairEpsilonFactor F ψ ν (c _ D) (c _ E) a ∧
            IsArithmeticPairEpsilonFactor F ec ε hε ψ (parameterForget F D)
              (parameterForget F E) a.1 a.2

theorem unpack (c : FullMap.{uF,uP,uA} F) :
    IsFullCorrespondence F c ↔ (∀ n, Function.Bijective (c n)) ∧ Conditions F c :=
  Iff.rfl

-- The parameter and representation carrier universes are intentionally independent.
set_option linter.checkUnivs false in
abbrev RecFamily :=
  (n : ℕ+) → AutomorphicClass.{uF,uA} F n ≃ WeilDeligneClass.{uF,uP} F n

def fromRec (r : RecFamily.{uF,uP,uA} F) : FullMap.{uF,uP,uA} F :=
  fun n => (r n).symm

def toRec (c : FullMap.{uF,uP,uA} F) (hc : ∀ n, Function.Bijective (c n)) :
    RecFamily.{uF,uP,uA} F := fun n => (Equiv.ofBijective (c n) (hc n)).symm

theorem fromRec_injective : Function.Injective (fromRec.{uF,uP,uA} F) := by
  intro r s h
  funext n
  have hs : (r n).symm = (s n).symm := Equiv.ext (fun D => congrFun (congrFun h n) D)
  exact congrArg Equiv.symm hs

theorem change_direction :
    FullCorrespondenceExistsUnique.{uF,uP,uA} F ↔
    ∃! r : RecFamily.{uF,uP,uA} F, Conditions F (fromRec F r) := by
  constructor
  · rintro ⟨c, hc, huniq⟩
    obtain ⟨hb, he⟩ := (unpack F c).mp hc
    refine ⟨toRec F c hb, he, ?_⟩
    intro r hr
    apply fromRec_injective F
    exact huniq (fromRec F r) ((unpack F _).mpr ⟨fun n => (r n).symm.bijective, hr⟩)
  · rintro ⟨r, hr, huniq⟩
    refine ⟨fromRec F r, (unpack F _).mpr ⟨fun n => (r n).symm.bijective, hr⟩, ?_⟩
    intro c hc
    obtain ⟨hb, he⟩ := (unpack F c).mp hc
    exact congrArg (fromRec F) (huniq (toRec F c hb) he)

#print axioms LLCGLAudit.change_direction
end LLCGLAudit
