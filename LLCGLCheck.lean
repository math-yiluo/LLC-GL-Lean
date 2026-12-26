import Langlands.Correspondence.FullCorrespondenceProof
import LLCGLDirect

/-!
This is a consumer of the extracted theorem. The second type repeats the outer
quantifiers and six conditions to detect a change of target or an extra premise.
-/
namespace LLCGLAudit
open Langlands Langlands.Correspondence
universe uF uP uA

theorem exactTarget : FullCorrespondenceStatement.{uF, uP, uA} :=
  fullCorrespondenceStatement.{uF, uP, uA}

theorem expandedTarget :
    ∀ (p : ℕ) [Fact p.Prime] (F : PadicField.{uF} p),
    ∃! c : FullMap.{uF, uP, uA} F,
      RankwiseBijective F c ∧ DualCompatibility F c ∧
        ∃ e : ReciprocityCandidate F, IsGeometricReciprocity F e ∧
          RankOneCompatibility F e c ∧ DeterminantCompatibility F e c ∧
          TwistCompatibility F e c ∧ FullFactorCompatibility F e c :=
  fullCorrespondenceStatement.{uF, uP, uA}

/-- The family of inverse equivalences, with all character and pair clauses. -/
theorem automorphicToWD (p : ℕ) [Fact p.Prime] (F : PadicField.{uF} p) :
    ∃! r : RecFamily.{uF,uP,uA} F, Conditions F (fromRec F r) :=
  (change_direction F).mp (fullCorrespondenceStatement.{uF,uP,uA} p F)

/-- The correspondence with rank-one, pair, twist, center and dual comparisons
written directly for automorphic inputs. -/
theorem harrisTaylor (p : ℕ) [Fact p.Prime] (F : PadicField.{uF} p) :
    ∃! R : RecFamily.{uF,uP,uA} F, DirectConditions F R :=
  (direct_formulation F).mp (fullCorrespondenceStatement.{uF,uP,uA} p F)

#print axioms LLCGLAudit.harrisTaylor
#print axioms Langlands.Correspondence.FullCorrespondenceStatement
#print axioms Langlands.Correspondence.supercuspidalCorrespondence
#print axioms Langlands.Correspondence.fullCorrespondenceStatement
#print axioms LLCGLAudit.expandedTarget
#print axioms LLCGLAudit.automorphicToWD
end LLCGLAudit
