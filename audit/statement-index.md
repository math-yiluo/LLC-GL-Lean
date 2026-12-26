# Statement dependency index

The 184 Langlands modules in the source import closure are grouped below. A positive count means the module contributes to the transitive constant graph of the proposition. The count includes proof fields, instances, auxiliary definitions and generated declarations. A dash indicates an import without a reached constant. The corresponding prose files are from the source snapshot.

See [the semantic audit](../SEMANTICS.md) and [the declaration counts by module](statement-usage.tsv).

## The target and its quantifiers

[§§1, 4, 7](../SEMANTICS.md#1-quantifiers-direction-and-uniqueness)  ·  12 source modules

| Lean module under Langlands | Notes | Reached declarations |
|---|---|---:|
| [Correspondence.ArithmeticFactors](../Langlands/Correspondence/ArithmeticFactors.lean) | [md](../Langlands/Correspondence/ArithmeticFactors.md) | 16 |
| [Correspondence.AutomorphicRelations](../Langlands/Correspondence/AutomorphicRelations.lean) | [md](../Langlands/Correspondence/AutomorphicRelations.md) | 13 |
| [Correspondence.Domains](../Langlands/Correspondence/Domains.lean) | [md](../Langlands/Correspondence/Domains.md) | 5 |
| [Correspondence.FullFactorCompatibility](../Langlands/Correspondence/FullFactorCompatibility.lean) | [md](../Langlands/Correspondence/FullFactorCompatibility.md) | 7 |
| [Correspondence.FullLFactorCompatibility](../Langlands/Correspondence/FullLFactorCompatibility.lean) | [md](../Langlands/Correspondence/FullLFactorCompatibility.md) | 6 |
| [Correspondence.FullSpecification](../Langlands/Correspondence/FullSpecification.lean) | [md](../Langlands/Correspondence/FullSpecification.md) | 3 |
| [Correspondence.LocalConventions](../Langlands/Correspondence/LocalConventions.lean) | [md](../Langlands/Correspondence/LocalConventions.md) | 13 |
| [Correspondence.OperationCompatibility](../Langlands/Correspondence/OperationCompatibility.lean) | [md](../Langlands/Correspondence/OperationCompatibility.md) | 15 |
| [Correspondence.SupercuspidalFactorCompatibility](../Langlands/Correspondence/SupercuspidalFactorCompatibility.lean) | [md](../Langlands/Correspondence/SupercuspidalFactorCompatibility.md) | — |
| [Correspondence.SupercuspidalRelations](../Langlands/Correspondence/SupercuspidalRelations.lean) | [md](../Langlands/Correspondence/SupercuspidalRelations.md) | — |
| [Correspondence.SupercuspidalSpecification](../Langlands/Correspondence/SupercuspidalSpecification.lean) | [md](../Langlands/Correspondence/SupercuspidalSpecification.md) | — |
| [Correspondence.UnramifiedNormalization](../Langlands/Correspondence/UnramifiedNormalization.lean) | [md](../Langlands/Correspondence/UnramifiedNormalization.md) | — |

## Local fields and Galois action

[§2](../SEMANTICS.md#2-field-valuation-and-reciprocity)  ·  17 source modules

| Lean module under Langlands | Notes | Reached declarations |
|---|---|---:|
| [Galois.FiniteField.Comparison](../Langlands/Galois/FiniteField/Comparison.lean) | [md](../Langlands/Galois/FiniteField/Comparison.md) | — |
| [Galois.FiniteField.ComparisonProof](../Langlands/Galois/FiniteField/ComparisonProof.lean) | [md](../Langlands/Galois/FiniteField/ComparisonProof.md) | 55 |
| [Galois.FiniteField.Frobenius](../Langlands/Galois/FiniteField/Frobenius.lean) | [md](../Langlands/Galois/FiniteField/Frobenius.md) | 15 |
| [Galois.Local.AbsoluteDefinitions](../Langlands/Galois/Local/AbsoluteDefinitions.lean) | [md](../Langlands/Galois/Local/AbsoluteDefinitions.md) | 68 |
| [Galois.Local.AbsoluteProof](../Langlands/Galois/Local/AbsoluteProof.lean) | [md](../Langlands/Galois/Local/AbsoluteProof.md) | 12 |
| [Galois.Local.AbsoluteStatement](../Langlands/Galois/Local/AbsoluteStatement.lean) | [md](../Langlands/Galois/Local/AbsoluteStatement.md) | — |
| [Galois.Local.SpectralDefinitions](../Langlands/Galois/Local/SpectralDefinitions.lean) | [md](../Langlands/Galois/Local/SpectralDefinitions.md) | 35 |
| [Galois.Local.SpectralProof](../Langlands/Galois/Local/SpectralProof.lean) | [md](../Langlands/Galois/Local/SpectralProof.md) | 13 |
| [Galois.Local.SpectralStatement](../Langlands/Galois/Local/SpectralStatement.lean) | [md](../Langlands/Galois/Local/SpectralStatement.md) | — |
| [LocalField.Canonical](../Langlands/LocalField/Canonical.lean) | [md](../Langlands/LocalField/Canonical.md) | 5 |
| [LocalField.Definitions](../Langlands/LocalField/Definitions.lean) | [md](../Langlands/LocalField/Definitions.md) | 18 |
| [LocalField.Extension](../Langlands/LocalField/Extension.lean) | [md](../Langlands/LocalField/Extension.md) | 17 |
| [LocalField.Normalization.Definitions](../Langlands/LocalField/Normalization/Definitions.lean) | [md](../Langlands/LocalField/Normalization/Definitions.md) | 9 |
| [LocalField.Normalization.Proof](../Langlands/LocalField/Normalization/Proof.lean) | [md](../Langlands/LocalField/Normalization/Proof.md) | 14 |
| [LocalField.Normalization.Statement](../Langlands/LocalField/Normalization/Statement.lean) | [md](../Langlands/LocalField/Normalization/Statement.md) | — |
| [LocalField.Topology](../Langlands/LocalField/Topology.lean) | [md](../Langlands/LocalField/Topology.md) | 1 |
| [LocalField.Uniformizer](../Langlands/LocalField/Uniformizer.lean) | [md](../Langlands/LocalField/Uniformizer.md) | — |

## Weil group and Weil–Deligne objects

[§3](../SEMANTICS.md#3-which-objects-occur)  ·  40 source modules

| Lean module under Langlands | Notes | Reached declarations |
|---|---|---:|
| [Weil.Algebraic](../Langlands/Weil/Algebraic.lean) | [md](../Langlands/Weil/Algebraic.md) | — |
| [Weil.AlgebraicProof](../Langlands/Weil/AlgebraicProof.lean) | [md](../Langlands/Weil/AlgebraicProof.md) | 1 |
| [Weil.Local.Assembly](../Langlands/Weil/Local/Assembly.lean) | [md](../Langlands/Weil/Local/Assembly.md) | 31 |
| [Weil.Local.DegreeCharacters](../Langlands/Weil/Local/DegreeCharacters.lean) | [md](../Langlands/Weil/Local/DegreeCharacters.md) | 6 |
| [Weil.Local.Parameters](../Langlands/Weil/Local/Parameters.lean) | [md](../Langlands/Weil/Local/Parameters.md) | 4 |
| [Weil.Local.ResidueCharacters](../Langlands/Weil/Local/ResidueCharacters.lean) | [md](../Langlands/Weil/Local/ResidueCharacters.md) | 3 |
| [Weil.Pullback](../Langlands/Weil/Pullback.lean) | [md](../Langlands/Weil/Pullback.md) | 12 |
| [Weil.Representation.Basic](../Langlands/Weil/Representation/Basic.lean) | [md](../Langlands/Weil/Representation/Basic.md) | 26 |
| [Weil.Representation.CharacterLine](../Langlands/Weil/Representation/CharacterLine.lean) | [md](../Langlands/Weil/Representation/CharacterLine.md) | 4 |
| [Weil.Representation.Determinant](../Langlands/Weil/Representation/Determinant.lean) | [md](../Langlands/Weil/Representation/Determinant.md) | 2 |
| [Weil.Representation.DirectSum](../Langlands/Weil/Representation/DirectSum.lean) | [md](../Langlands/Weil/Representation/DirectSum.md) | — |
| [Weil.Representation.Dual](../Langlands/Weil/Representation/Dual.lean) | [md](../Langlands/Weil/Representation/Dual.md) | 3 |
| [Weil.Representation.DualClasses](../Langlands/Weil/Representation/DualClasses.lean) | [md](../Langlands/Weil/Representation/DualClasses.md) | — |
| [Weil.Representation.Induction](../Langlands/Weil/Representation/Induction.lean) | [md](../Langlands/Weil/Representation/Induction.md) | 26 |
| [Weil.Representation.InductionContinuity](../Langlands/Weil/Representation/InductionContinuity.lean) | [md](../Langlands/Weil/Representation/InductionContinuity.md) | 2 |
| [Weil.Representation.InductionTopology](../Langlands/Weil/Representation/InductionTopology.lean) | [md](../Langlands/Weil/Representation/InductionTopology.md) | — |
| [Weil.Representation.Invariants](../Langlands/Weil/Representation/Invariants.lean) | [md](../Langlands/Weil/Representation/Invariants.md) | 7 |
| [Weil.Representation.OperationClosureProof](../Langlands/Weil/Representation/OperationClosureProof.lean) | [md](../Langlands/Weil/Representation/OperationClosureProof.md) | 4 |
| [Weil.Representation.Operations](../Langlands/Weil/Representation/Operations.lean) | [md](../Langlands/Weil/Representation/Operations.md) | — |
| [Weil.Representation.Predicates](../Langlands/Weil/Representation/Predicates.lean) | [md](../Langlands/Weil/Representation/Predicates.md) | 5 |
| [Weil.Representation.Restriction](../Langlands/Weil/Representation/Restriction.lean) | [md](../Langlands/Weil/Representation/Restriction.md) | 6 |
| [Weil.Representation.SumsTensor](../Langlands/Weil/Representation/SumsTensor.lean) | [md](../Langlands/Weil/Representation/SumsTensor.md) | 3 |
| [Weil.Representation.Twist](../Langlands/Weil/Representation/Twist.lean) | [md](../Langlands/Weil/Representation/Twist.md) | 3 |
| [Weil.Representation.TwistClasses](../Langlands/Weil/Representation/TwistClasses.lean) | [md](../Langlands/Weil/Representation/TwistClasses.md) | — |
| [Weil.Representation.TwistProperties](../Langlands/Weil/Representation/TwistProperties.lean) | [md](../Langlands/Weil/Representation/TwistProperties.md) | 1 |
| [Weil.Topology](../Langlands/Weil/Topology.lean) | [md](../Langlands/Weil/Topology.md) | — |
| [Weil.TopologyProof](../Langlands/Weil/TopologyProof.lean) | [md](../Langlands/Weil/TopologyProof.md) | — |
| [WeilDeligne.Basic](../Langlands/WeilDeligne/Basic.lean) | [md](../Langlands/WeilDeligne/Basic.md) | 59 |
| [WeilDeligne.DirectSum](../Langlands/WeilDeligne/DirectSum.lean) | [md](../Langlands/WeilDeligne/DirectSum.md) | — |
| [WeilDeligne.Dual](../Langlands/WeilDeligne/Dual.lean) | [md](../Langlands/WeilDeligne/Dual.md) | 14 |
| [WeilDeligne.Induction](../Langlands/WeilDeligne/Induction.lean) | [md](../Langlands/WeilDeligne/Induction.md) | — |
| [WeilDeligne.InductionAlong](../Langlands/WeilDeligne/InductionAlong.lean) | [md](../Langlands/WeilDeligne/InductionAlong.md) | — |
| [WeilDeligne.Kernels](../Langlands/WeilDeligne/Kernels.lean) | [md](../Langlands/WeilDeligne/Kernels.md) | 9 |
| [WeilDeligne.ParameterInduction](../Langlands/WeilDeligne/ParameterInduction.lean) | [md](../Langlands/WeilDeligne/ParameterInduction.md) | — |
| [WeilDeligne.ParameterRelations](../Langlands/WeilDeligne/ParameterRelations.lean) | [md](../Langlands/WeilDeligne/ParameterRelations.md) | 3 |
| [WeilDeligne.ParameterRestriction](../Langlands/WeilDeligne/ParameterRestriction.lean) | [md](../Langlands/WeilDeligne/ParameterRestriction.md) | — |
| [WeilDeligne.Parameters](../Langlands/WeilDeligne/Parameters.lean) | [md](../Langlands/WeilDeligne/Parameters.md) | 6 |
| [WeilDeligne.Restriction](../Langlands/WeilDeligne/Restriction.lean) | [md](../Langlands/WeilDeligne/Restriction.md) | 3 |
| [WeilDeligne.SumsTensor](../Langlands/WeilDeligne/SumsTensor.lean) | [md](../Langlands/WeilDeligne/SumsTensor.md) | 16 |
| [WeilDeligne.Twist](../Langlands/WeilDeligne/Twist.lean) | [md](../Langlands/WeilDeligne/Twist.md) | 7 |

## Reciprocity and finite extensions

[§2](../SEMANTICS.md#2-field-valuation-and-reciprocity)  ·  11 source modules

| Lean module under Langlands | Notes | Reached declarations |
|---|---|---:|
| [ClassFieldTheory.Local.Completion](../Langlands/ClassFieldTheory/Local/Completion.lean) | [md](../Langlands/ClassFieldTheory/Local/Completion.md) | 29 |
| [ClassFieldTheory.Local.FiniteArtin](../Langlands/ClassFieldTheory/Local/FiniteArtin.lean) | [md](../Langlands/ClassFieldTheory/Local/FiniteArtin.md) | 10 |
| [ClassFieldTheory.Local.Galois](../Langlands/ClassFieldTheory/Local/Galois.lean) | [md](../Langlands/ClassFieldTheory/Local/Galois.md) | 34 |
| [ClassFieldTheory.Local.Norms](../Langlands/ClassFieldTheory/Local/Norms.lean) | [md](../Langlands/ClassFieldTheory/Local/Norms.md) | 2 |
| [ClassFieldTheory.Local.ProfiniteReciprocityStatement](../Langlands/ClassFieldTheory/Local/ProfiniteReciprocityStatement.lean) | [md](../Langlands/ClassFieldTheory/Local/ProfiniteReciprocityStatement.md) | 9 |
| [ClassFieldTheory.Local.ReciprocityRelations](../Langlands/ClassFieldTheory/Local/ReciprocityRelations.lean) | [md](../Langlands/ClassFieldTheory/Local/ReciprocityRelations.md) | 9 |
| [ClassFieldTheory.Local.ReciprocitySystem](../Langlands/ClassFieldTheory/Local/ReciprocitySystem.lean) | [md](../Langlands/ClassFieldTheory/Local/ReciprocitySystem.md) | 76 |
| [ClassFieldTheory.Local.Transfer](../Langlands/ClassFieldTheory/Local/Transfer.lean) | [md](../Langlands/ClassFieldTheory/Local/Transfer.md) | 31 |
| [ClassFieldTheory.Local.Units](../Langlands/ClassFieldTheory/Local/Units.lean) | [md](../Langlands/ClassFieldTheory/Local/Units.md) | 3 |
| [ClassFieldTheory.Local.WeilAbelianization](../Langlands/ClassFieldTheory/Local/WeilAbelianization.lean) | [md](../Langlands/ClassFieldTheory/Local/WeilAbelianization.md) | 7 |
| [ClassFieldTheory.Local.WeilReciprocityStatement](../Langlands/ClassFieldTheory/Local/WeilReciprocityStatement.lean) | [md](../Langlands/ClassFieldTheory/Local/WeilReciprocityStatement.md) | 1 |

## Matrices, parabolics and normalized induction

[§6](../SEMANTICS.md#6-automorphic-factors-including-nongeneric-pairs)  ·  15 source modules

| Lean module under Langlands | Notes | Reached declarations |
|---|---|---:|
| [Group.GL.Basic](../Langlands/Group/GL/Basic.lean) | [md](../Langlands/Group/GL/Basic.md) | 11 |
| [Group.GL.BlockModulus](../Langlands/Group/GL/BlockModulus.lean) | [md](../Langlands/Group/GL/BlockModulus.md) | 15 |
| [Group.GL.Blocks](../Langlands/Group/GL/Blocks.lean) | [md](../Langlands/Group/GL/Blocks.md) | 44 |
| [Group.GL.Maps](../Langlands/Group/GL/Maps.lean) | [md](../Langlands/Group/GL/Maps.md) | 30 |
| [Group.GL.NormalizedCharacter](../Langlands/Group/GL/NormalizedCharacter.lean) | [md](../Langlands/Group/GL/NormalizedCharacter.md) | 13 |
| [Group.GL.Padic](../Langlands/Group/GL/Padic.lean) | [md](../Langlands/Group/GL/Padic.md) | 6 |
| [Group.GL.PadicBlocks](../Langlands/Group/GL/PadicBlocks.lean) | [md](../Langlands/Group/GL/PadicBlocks.md) | 2 |
| [Group.GL.RankMaps](../Langlands/Group/GL/RankMaps.lean) | [md](../Langlands/Group/GL/RankMaps.md) | 17 |
| [Group.GL.UnramifiedCharacter](../Langlands/Group/GL/UnramifiedCharacter.lean) | [md](../Langlands/Group/GL/UnramifiedCharacter.md) | — |
| [Group.GL.UpperUnipotent](../Langlands/Group/GL/UpperUnipotent.lean) | [md](../Langlands/Group/GL/UpperUnipotent.md) | 19 |
| [Group.LeftQuotient](../Langlands/Group/LeftQuotient.lean) | [md](../Langlands/Group/LeftQuotient.md) | 7 |
| [Representation.Induction.BlockFactors](../Langlands/Representation/Induction/BlockFactors.lean) | [md](../Langlands/Representation/Induction/BlockFactors.md) | 4 |
| [Representation.Induction.Definitions](../Langlands/Representation/Induction/Definitions.lean) | [md](../Langlands/Representation/Induction/Definitions.md) | 12 |
| [Representation.Induction.Parabolic](../Langlands/Representation/Induction/Parabolic.lean) | [md](../Langlands/Representation/Induction/Parabolic.md) | 17 |
| [Representation.Tensor.Finite](../Langlands/Representation/Tensor/Finite.lean) | [md](../Langlands/Representation/Tensor/Finite.md) | 20 |

## Zeta integrals and Whittaker models

[§6](../SEMANTICS.md#6-automorphic-factors-including-nongeneric-pairs)  ·  22 source modules

| Lean module under Langlands | Notes | Reached declarations |
|---|---|---:|
| [Analysis.Local.QuotientMeasure](../Langlands/Analysis/Local/QuotientMeasure.lean) | [md](../Langlands/Analysis/Local/QuotientMeasure.md) | 6 |
| [Representation.RankinSelberg.AnalyticBridge](../Langlands/Representation/RankinSelberg/AnalyticBridge.lean) | [md](../Langlands/Representation/RankinSelberg/AnalyticBridge.md) | — |
| [Representation.RankinSelberg.AnalyticStatement](../Langlands/Representation/RankinSelberg/AnalyticStatement.lean) | [md](../Langlands/Representation/RankinSelberg/AnalyticStatement.md) | 7 |
| [Representation.RankinSelberg.EpsilonFactor](../Langlands/Representation/RankinSelberg/EpsilonFactor.lean) | [md](../Langlands/Representation/RankinSelberg/EpsilonFactor.md) | 9 |
| [Representation.RankinSelberg.FunctionalEquationStatement](../Langlands/Representation/RankinSelberg/FunctionalEquationStatement.lean) | [md](../Langlands/Representation/RankinSelberg/FunctionalEquationStatement.md) | 27 |
| [Representation.RankinSelberg.GammaFactor](../Langlands/Representation/RankinSelberg/GammaFactor.lean) | [md](../Langlands/Representation/RankinSelberg/GammaFactor.md) | — |
| [Representation.RankinSelberg.LanglandsFactors](../Langlands/Representation/RankinSelberg/LanglandsFactors.lean) | [md](../Langlands/Representation/RankinSelberg/LanglandsFactors.md) | 6 |
| [Representation.RankinSelberg.LanglandsQuotientLFactorStatement](../Langlands/Representation/RankinSelberg/LanglandsQuotientLFactorStatement.lean) | [md](../Langlands/Representation/RankinSelberg/LanglandsQuotientLFactorStatement.md) | 1 |
| [Representation.RankinSelberg.LocalConverseStatement](../Langlands/Representation/RankinSelberg/LocalConverseStatement.lean) | [md](../Langlands/Representation/RankinSelberg/LocalConverseStatement.md) | 4 |
| [Representation.RankinSelberg.LocalFactor](../Langlands/Representation/RankinSelberg/LocalFactor.lean) | [md](../Langlands/Representation/RankinSelberg/LocalFactor.md) | 8 |
| [Representation.RankinSelberg.Measures](../Langlands/Representation/RankinSelberg/Measures.lean) | [md](../Langlands/Representation/RankinSelberg/Measures.md) | 13 |
| [Representation.RankinSelberg.PadicPairFactors](../Langlands/Representation/RankinSelberg/PadicPairFactors.lean) | [md](../Langlands/Representation/RankinSelberg/PadicPairFactors.md) | 8 |
| [Representation.RankinSelberg.PairLFactor](../Langlands/Representation/RankinSelberg/PairLFactor.lean) | [md](../Langlands/Representation/RankinSelberg/PairLFactor.md) | 3 |
| [Representation.RankinSelberg.QuotientIntegrals](../Langlands/Representation/RankinSelberg/QuotientIntegrals.lean) | [md](../Langlands/Representation/RankinSelberg/QuotientIntegrals.md) | 43 |
| [Representation.RankinSelberg.RationalContinuation](../Langlands/Representation/RankinSelberg/RationalContinuation.lean) | [md](../Langlands/Representation/RankinSelberg/RationalContinuation.md) | 2 |
| [Representation.RankinSelberg.RationalZeta](../Langlands/Representation/RankinSelberg/RationalZeta.lean) | [md](../Langlands/Representation/RankinSelberg/RationalZeta.md) | 7 |
| [Representation.RankinSelberg.TwistInvariance](../Langlands/Representation/RankinSelberg/TwistInvariance.lean) | [md](../Langlands/Representation/RankinSelberg/TwistInvariance.md) | — |
| [Representation.Whittaker.Algebraic](../Langlands/Representation/Whittaker/Algebraic.lean) | [md](../Langlands/Representation/Whittaker/Algebraic.md) | 27 |
| [Representation.Whittaker.AlgebraicTwist](../Langlands/Representation/Whittaker/AlgebraicTwist.lean) | [md](../Langlands/Representation/Whittaker/AlgebraicTwist.md) | — |
| [Representation.Whittaker.DualTransform](../Langlands/Representation/Whittaker/DualTransform.lean) | [md](../Langlands/Representation/Whittaker/DualTransform.md) | 14 |
| [Representation.Whittaker.GeneralLinear](../Langlands/Representation/Whittaker/GeneralLinear.lean) | [md](../Langlands/Representation/Whittaker/GeneralLinear.md) | 8 |
| [Representation.Whittaker.Twist](../Langlands/Representation/Whittaker/Twist.lean) | [md](../Langlands/Representation/Whittaker/Twist.md) | — |

## Smooth representations and the classification

[§§3–4](../SEMANTICS.md#3-which-objects-occur)  ·  44 source modules

| Lean module under Langlands | Notes | Reached declarations |
|---|---|---:|
| [Representation.Category.Basic](../Langlands/Representation/Category/Basic.lean) | [md](../Langlands/Representation/Category/Basic.md) | 14 |
| [Representation.Category.Twist](../Langlands/Representation/Category/Twist.lean) | [md](../Langlands/Representation/Category/Twist.md) | 2 |
| [Representation.Classification.ConstituentRelations](../Langlands/Representation/Classification/ConstituentRelations.lean) | [md](../Langlands/Representation/Classification/ConstituentRelations.md) | 1 |
| [Representation.Classification.Essential](../Langlands/Representation/Classification/Essential.lean) | [md](../Langlands/Representation/Classification/Essential.md) | 3 |
| [Representation.Classification.LanglandsData](../Langlands/Representation/Classification/LanglandsData.lean) | [md](../Langlands/Representation/Classification/LanglandsData.md) | 15 |
| [Representation.Classification.Segments](../Langlands/Representation/Classification/Segments.lean) | [md](../Langlands/Representation/Classification/Segments.md) | 1 |
| [Representation.Classification.Supercuspidal](../Langlands/Representation/Classification/Supercuspidal.lean) | [md](../Langlands/Representation/Classification/Supercuspidal.md) | — |
| [Representation.Classification.SupercuspidalTwist](../Langlands/Representation/Classification/SupercuspidalTwist.lean) | [md](../Langlands/Representation/Classification/SupercuspidalTwist.md) | 2 |
| [Representation.Classification.Tempered](../Langlands/Representation/Classification/Tempered.lean) | [md](../Langlands/Representation/Classification/Tempered.md) | 8 |
| [Representation.Conductor.Congruence](../Langlands/Representation/Conductor/Congruence.lean) | [md](../Langlands/Representation/Conductor/Congruence.md) | 31 |
| [Representation.Dual.Definitions](../Langlands/Representation/Dual/Definitions.lean) | [md](../Langlands/Representation/Dual/Definitions.md) | 9 |
| [Representation.Jacquet.CharacterTwistEquiv](../Langlands/Representation/Jacquet/CharacterTwistEquiv.lean) | [md](../Langlands/Representation/Jacquet/CharacterTwistEquiv.md) | — |
| [Representation.Jacquet.Coinvariants](../Langlands/Representation/Jacquet/Coinvariants.lean) | [md](../Langlands/Representation/Jacquet/Coinvariants.md) | — |
| [Representation.Jacquet.PositiveCharacter](../Langlands/Representation/Jacquet/PositiveCharacter.lean) | [md](../Langlands/Representation/Jacquet/PositiveCharacter.md) | 5 |
| [Representation.MatrixCoefficient.Definitions](../Langlands/Representation/MatrixCoefficient/Definitions.lean) | [md](../Langlands/Representation/MatrixCoefficient/Definitions.md) | 11 |
| [Representation.MatrixCoefficient.LawsProof](../Langlands/Representation/MatrixCoefficient/LawsProof.lean) | [md](../Langlands/Representation/MatrixCoefficient/LawsProof.md) | — |
| [Representation.MatrixCoefficient.LawsStatement](../Langlands/Representation/MatrixCoefficient/LawsStatement.lean) | [md](../Langlands/Representation/MatrixCoefficient/LawsStatement.md) | — |
| [Representation.MatrixCoefficient.ModuloCenter](../Langlands/Representation/MatrixCoefficient/ModuloCenter.lean) | [md](../Langlands/Representation/MatrixCoefficient/ModuloCenter.md) | 13 |
| [Representation.Smooth.Admissibility.CofinalProof](../Langlands/Representation/Smooth/Admissibility/CofinalProof.lean) | [md](../Langlands/Representation/Smooth/Admissibility/CofinalProof.md) | — |
| [Representation.Smooth.Admissibility.CofinalStatement](../Langlands/Representation/Smooth/Admissibility/CofinalStatement.lean) | [md](../Langlands/Representation/Smooth/Admissibility/CofinalStatement.md) | — |
| [Representation.Smooth.Admissibility.EquivalenceProof](../Langlands/Representation/Smooth/Admissibility/EquivalenceProof.lean) | [md](../Langlands/Representation/Smooth/Admissibility/EquivalenceProof.md) | — |
| [Representation.Smooth.Admissibility.EquivalenceStatement](../Langlands/Representation/Smooth/Admissibility/EquivalenceStatement.lean) | [md](../Langlands/Representation/Smooth/Admissibility/EquivalenceStatement.md) | — |
| [Representation.Smooth.Contragredient.Definitions](../Langlands/Representation/Smooth/Contragredient/Definitions.lean) | [md](../Langlands/Representation/Smooth/Contragredient/Definitions.md) | 3 |
| [Representation.Smooth.Definitions](../Langlands/Representation/Smooth/Definitions.lean) | [md](../Langlands/Representation/Smooth/Definitions.md) | 4 |
| [Representation.Smooth.FixedVectors.Definitions](../Langlands/Representation/Smooth/FixedVectors/Definitions.lean) | [md](../Langlands/Representation/Smooth/FixedVectors/Definitions.md) | — |
| [Representation.Smooth.SmoothPart.BasicProof](../Langlands/Representation/Smooth/SmoothPart/BasicProof.lean) | [md](../Langlands/Representation/Smooth/SmoothPart/BasicProof.md) | 2 |
| [Representation.Smooth.SmoothPart.BasicStatement](../Langlands/Representation/Smooth/SmoothPart/BasicStatement.lean) | [md](../Langlands/Representation/Smooth/SmoothPart/BasicStatement.md) | — |
| [Representation.Smooth.SmoothPart.Definitions](../Langlands/Representation/Smooth/SmoothPart/Definitions.lean) | [md](../Langlands/Representation/Smooth/SmoothPart/Definitions.md) | 15 |
| [Representation.Smooth.Transfer.PullbackProof](../Langlands/Representation/Smooth/Transfer/PullbackProof.lean) | [md](../Langlands/Representation/Smooth/Transfer/PullbackProof.md) | 2 |
| [Representation.Smooth.Transfer.PullbackStatement](../Langlands/Representation/Smooth/Transfer/PullbackStatement.lean) | [md](../Langlands/Representation/Smooth/Transfer/PullbackStatement.md) | — |
| [Representation.Twist.AdmissibilityProof](../Langlands/Representation/Twist/AdmissibilityProof.lean) | [md](../Langlands/Representation/Twist/AdmissibilityProof.md) | — |
| [Representation.Twist.AdmissibilityStatement](../Langlands/Representation/Twist/AdmissibilityStatement.lean) | [md](../Langlands/Representation/Twist/AdmissibilityStatement.md) | — |
| [Representation.Twist.AlgebraProof](../Langlands/Representation/Twist/AlgebraProof.lean) | [md](../Langlands/Representation/Twist/AlgebraProof.md) | 2 |
| [Representation.Twist.AlgebraStatement](../Langlands/Representation/Twist/AlgebraStatement.lean) | [md](../Langlands/Representation/Twist/AlgebraStatement.md) | — |
| [Representation.Twist.ContinuousCharacterProof](../Langlands/Representation/Twist/ContinuousCharacterProof.lean) | [md](../Langlands/Representation/Twist/ContinuousCharacterProof.md) | 1 |
| [Representation.Twist.ContinuousCharacterStatement](../Langlands/Representation/Twist/ContinuousCharacterStatement.lean) | [md](../Langlands/Representation/Twist/ContinuousCharacterStatement.md) | — |
| [Representation.Twist.Definitions](../Langlands/Representation/Twist/Definitions.lean) | [md](../Langlands/Representation/Twist/Definitions.md) | 13 |
| [Representation.Twist.RealPower](../Langlands/Representation/Twist/RealPower.lean) | [md](../Langlands/Representation/Twist/RealPower.md) | 5 |
| [Representation.Twist.SmoothProof](../Langlands/Representation/Twist/SmoothProof.lean) | [md](../Langlands/Representation/Twist/SmoothProof.md) | 2 |
| [Representation.Twist.SmoothStatement](../Langlands/Representation/Twist/SmoothStatement.lean) | [md](../Langlands/Representation/Twist/SmoothStatement.md) | — |
| [Representation.Twist.SubquotientDefinitions](../Langlands/Representation/Twist/SubquotientDefinitions.lean) | [md](../Langlands/Representation/Twist/SubquotientDefinitions.md) | — |
| [Representation.Twist.SubquotientProof](../Langlands/Representation/Twist/SubquotientProof.lean) | [md](../Langlands/Representation/Twist/SubquotientProof.md) | — |
| [Representation.Twist.SubquotientStatement](../Langlands/Representation/Twist/SubquotientStatement.lean) | [md](../Langlands/Representation/Twist/SubquotientStatement.md) | — |
| [Representation.Unitary.Basic](../Langlands/Representation/Unitary/Basic.lean) | [md](../Langlands/Representation/Unitary/Basic.md) | 2 |

## Measures and characters

[§7](../SEMANTICS.md#7-pair-quantifiers-and-non-vacuity)  ·  5 source modules

| Lean module under Langlands | Notes | Reached declarations |
|---|---|---:|
| [HarmonicAnalysis.Basic](../Langlands/HarmonicAnalysis/Basic.lean) | [md](../Langlands/HarmonicAnalysis/Basic.md) | 27 |
| [HarmonicAnalysis.CharacterTransport](../Langlands/HarmonicAnalysis/CharacterTransport.lean) | [md](../Langlands/HarmonicAnalysis/CharacterTransport.md) | 14 |
| [HarmonicAnalysis.Conductor](../Langlands/HarmonicAnalysis/Conductor.lean) | [md](../Langlands/HarmonicAnalysis/Conductor.md) | 21 |
| [HarmonicAnalysis.RowFourier](../Langlands/HarmonicAnalysis/RowFourier.lean) | [md](../Langlands/HarmonicAnalysis/RowFourier.md) | 4 |
| [Topology.CompactNormCharacter](../Langlands/Topology/CompactNormCharacter.lean) | [md](../Langlands/Topology/CompactNormCharacter.md) | — |

## Arithmetic factors and virtual representations

[§5](../SEMANTICS.md#5-arithmetic-factors)  ·  18 source modules

| Lean module under Langlands | Notes | Reached declarations |
|---|---|---:|
| [LocalFactor.Abelian.Definitions](../Langlands/LocalFactor/Abelian/Definitions.lean) | [md](../Langlands/LocalFactor/Abelian/Definitions.md) | 10 |
| [LocalFactor.Abelian.Padic](../Langlands/LocalFactor/Abelian/Padic.lean) | [md](../Langlands/LocalFactor/Abelian/Padic.md) | — |
| [LocalFactor.CommonClosure](../Langlands/LocalFactor/CommonClosure.lean) | [md](../Langlands/LocalFactor/CommonClosure.md) | 44 |
| [LocalFactor.CommonClosureGamma](../Langlands/LocalFactor/CommonClosureGamma.lean) | [md](../Langlands/LocalFactor/CommonClosureGamma.md) | 2 |
| [LocalFactor.CommonClosureSpectral](../Langlands/LocalFactor/CommonClosureSpectral.lean) | [md](../Langlands/LocalFactor/CommonClosureSpectral.md) | 14 |
| [LocalFactor.CommonClosureWeilDeligne](../Langlands/LocalFactor/CommonClosureWeilDeligne.lean) | [md](../Langlands/LocalFactor/CommonClosureWeilDeligne.md) | 13 |
| [LocalFactor.Euler](../Langlands/LocalFactor/Euler.lean) | [md](../Langlands/LocalFactor/Euler.md) | — |
| [LocalFactor.Euler.Definitions](../Langlands/LocalFactor/Euler/Definitions.lean) | [md](../Langlands/LocalFactor/Euler/Definitions.md) | 7 |
| [LocalFactor.NonabelianSystem](../Langlands/LocalFactor/NonabelianSystem.lean) | [md](../Langlands/LocalFactor/NonabelianSystem.md) | 10 |
| [LocalFactor.RankOne](../Langlands/LocalFactor/RankOne.lean) | [md](../Langlands/LocalFactor/RankOne.md) | 9 |
| [LocalFactor.SpectralTwist](../Langlands/LocalFactor/SpectralTwist.lean) | [md](../Langlands/LocalFactor/SpectralTwist.md) | 3 |
| [LocalFactor.WeilDeligne](../Langlands/LocalFactor/WeilDeligne.lean) | [md](../Langlands/LocalFactor/WeilDeligne.md) | 29 |
| [LocalFactor.WeilDelignePair](../Langlands/LocalFactor/WeilDelignePair.lean) | [md](../Langlands/LocalFactor/WeilDelignePair.md) | 1 |
| [VirtualRepresentation.Exact](../Langlands/VirtualRepresentation/Exact.lean) | [md](../Langlands/VirtualRepresentation/Exact.md) | 22 |
| [VirtualRepresentation.ExactInduction](../Langlands/VirtualRepresentation/ExactInduction.lean) | [md](../Langlands/VirtualRepresentation/ExactInduction.md) | 8 |
| [VirtualRepresentation.ExactRestriction](../Langlands/VirtualRepresentation/ExactRestriction.lean) | [md](../Langlands/VirtualRepresentation/ExactRestriction.md) | 12 |
| [VirtualRepresentation.ExactTwist](../Langlands/VirtualRepresentation/ExactTwist.lean) | [md](../Langlands/VirtualRepresentation/ExactTwist.md) | 19 |
| [VirtualRepresentation.Integral](../Langlands/VirtualRepresentation/Integral.lean) | [md](../Langlands/VirtualRepresentation/Integral.md) | 3 |
