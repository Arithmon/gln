import AnabelianGeometry.SectionConjecture.Places.Basic
import AnabelianGeometry.SectionConjecture.Places.Bertini
import AnabelianGeometry.SectionConjecture.GaussValuation.Extensions
import AnabelianGeometry.SectionConjecture.GenusInequality.SpecialisationOfPlaces
import AnabelianGeometry.SectionConjecture.Specialisation.Unramified
import AnabelianGeometry.SectionConjecture.Specialisation.OneBranchPoint
import AnabelianGeometry.SectionConjecture.Specialisation.InfiniteExtensions
import AnabelianGeometry.SectionConjecture.ConstantExtensions.ExtensionOfPlaces
import AnabelianGeometry.SectionConjecture.GoodReduction.AlmostAllValuations
import AnabelianGeometry.SectionConjecture.UnramifiedOutsideS.MaximalUnramified
import AnabelianGeometry.SectionConjecture.FundamentalGroups.HopfProperty
import AnabelianGeometry.SectionConjecture.Completions.DecompositionAndInertia
import AnabelianGeometry.SectionConjecture.FundamentalGroups.ChangeOfConstants
import AnabelianGeometry.SectionConjecture.FundamentalGroups.CuspsAndCentre
import AnabelianGeometry.SectionConjecture.MovingPointSpecialisation.Main
import AnabelianGeometry.SectionConjecture.CuspInertia.Main
import AnabelianGeometry.SectionConjecture.ExtensionOfASection.Main
import AnabelianGeometry.SectionConjecture.FundamentalGroups.LocalPoints
import AnabelianGeometry.SectionConjecture.FundamentalGroups.SectionFixesOnePlace
import AnabelianGeometry.SectionConjecture.Hurwitz.Main
import AnabelianGeometry.SectionConjecture.SchemesToFields.Main

set_option autoImplicit false

namespace SectionsAndComplements.FunctionField₂

theorem fieldForm_of (hRR : RiemannRochStatement) (hCa : Canon) (hRE : RiemannExistenceStatement) (hH : MochizukiHomTheorem) (hP : P) (hL : LocalToGlobalReciprocityLaw) : FieldForm :=
  have hBa := basics hRR
  have hHu := hurwitz_of_canon hRR hBa hCa
  have h1 := i1 hRR hBa i0
  have hR3 := specialisation_infinite_of_finite hBa (r2 hRR hHu hBa (bertini hRR) i0 h1 (UnramifiedSpecialisation.r1 hRR hHu hBa i0 h1))
  have hG := AlmostAllGoodReduction.good_reduction_almost_all_valuations hRR hBa i0 h1 constExt
  have hB := change_of_constants_bijective hRE profinite_surface_group_properties maximal_unramified_outside_properties constExt hG hRR
  have hM := SurfaceGroups₃.nonabelian_centreFree_cusps_of_riemannExistence hRE profinite_surface_group_properties maximal_unramified_outside_properties constExt hRR hBa
  have hPt := pt_of hP hM hB maximal_unramified_outside_properties constExt completion_decomposition_inertia
  end_holds hL hH (exists_extension_of_section (sp hRR hR3 hG hB hRE profinite_surface_group_properties maximal_unramified_outside_properties constExt h1) hM hRE maximal_unramified_outside_properties constExt hRR) hPt
    (fr_of hPt (cu hR3 hG maximal_unramified_outside_properties constExt i0 h1) profinite_surface_group_properties completion_decomposition_inertia constExt) hM profinite_surface_group_properties completion_decomposition_inertia constExt maximal_unramified_outside_properties

end SectionsAndComplements.FunctionField₂

theorem SectionsAndComplements.sectionConjecture_of (hRR : FunctionField₂.RiemannRochStatement) (hCa : FunctionField₂.Canon) (hRE : FunctionField₂.RiemannExistenceStatement) (hH : FunctionField₂.MochizukiHomTheorem) (hP : FunctionField₂.P) (hL : FunctionField₂.LocalToGlobalReciprocityLaw) :
    SectionConjecture :=
  SchemesToFields.sectionConjecture_of_fieldForm (FunctionField₂.fieldForm_of hRR hCa hRE hH hP hL)
