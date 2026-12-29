import Mathlib
import AnabelianGeometry.Foundations.RigidGeometry.DiscAutomorphisms.SubstitutionInverse
import AnabelianGeometry.Foundations.RigidGeometry.DiscAutomorphisms.Part09
import AnabelianGeometry.Foundations.RigidGeometry.DiscAutomorphisms.PolarParts
noncomputable section
namespace PadicSections.G.LocalCurveModels
open PadicSections.G.SectionDatumSenTheory

theorem disc_automorphisms_of_classes_of_terms (hL1 : L1) (hAx : AxLemma₄) (he : O6e) (hf : O6f) : O6 :=
  disc_automorphisms_of_existsSubstitutionExtension (existsSubstitutionExtension_isAwayFromConstantTerms hL1) O6c_of (substitution_preserves_rationality hAx) he hf

end PadicSections.G.LocalCurveModels
