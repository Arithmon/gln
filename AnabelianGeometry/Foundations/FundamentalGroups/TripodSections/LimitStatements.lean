import Mathlib
import AnabelianGeometry.Foundations.FundamentalGroups.GenusZeroFiniteness.Defs
import AnabelianGeometry.Foundations.FundamentalGroups.TripodSections.ActionOnKernel
import AnabelianGeometry.Foundations.ProfiniteGroups.LowerCentralSeries.Statement
import AnabelianGeometry.Foundations.FilteredGroupCocycles.Defs
import AnabelianGeometry.Foundations.FinitenessOfRationalPoints.LimitSections.UnramifiedLimit
import AnabelianGeometry.Foundations.FundamentalGroups.Specialisation.Datum
import AnabelianGeometry.Foundations.FundamentalGroups.TowerReduction.Gluing
import AnabelianGeometry.Foundations.NumberFields.FrobeniusPlaces.HermiteFrobeniusStatement
import AnabelianGeometry.Foundations.FundamentalGroups.GenusZeroFiniteness.FrobeniusLiftsConjugate
import AnabelianGeometry.Foundations.FundamentalGroups.TripodGroup.FrobeniusOnCuspsStatement
import AnabelianGeometry.Foundations.FundamentalGroups.TripodGroup.GeometricGroupStatement

noncomputable section

namespace PadicSections
namespace G

open GenusZeroSpecialisation SpecialisationDatum NrLE

def SectionLimit : Prop :=
  HermiteFrobeniusOpenSubgroup → CuspGeneratorsGenerate → TripodGeometricGroup →
  ∀ (l : ℕ), l.Prime → 5 ≤ l → ∀ (K : Type) [Field K] [NumberField K],
  ∀ S : Set (ValuationSubring K), S.Finite → Fin0.ContainsPlacesOverPrime l S →
  ∀ W : Subgroup (HE.GK K), IsOpen (W : Set (HE.GK K)) →
  ∀ ss : ℕ → (W →* Fin0.TripodPairGroup K l), (∀ i, Fin0.IsSectionInertiaCommuting l W S (ss i)) →
  ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ s : W →* Fin0.TripodPairGroup K l, Fin0.IsSectionInertiaCommuting l W S s ∧
    Fin0.SectionsTendstoUniformly (fun i => ss (φ i)) s

def SectionBaseFiniteness : Prop :=
  HermiteFrobeniusOpenSubgroup → FrobeniusLiftsSamePoint → CuspGeneratorsGenerate → TripodGeometricGroup →
  ∀ (l : ℕ), l.Prime → 5 ≤ l → ∀ (K : Type) [Field K] [NumberField K],
  ∀ S : Set (ValuationSubring K), S.Finite → Fin0.ContainsPlacesOverPrime l S →
  ∀ W : Subgroup (HE.GK K), IsOpen (W : Set (HE.GK K)) →
  ∀ s : W →* Fin0.TripodPairGroup K l, Fin0.IsSectionInertiaCommuting l W S s →
    B.PureGroupConclusion l (Fin0.Tpi K l).ker W (Fin0.AdS s) → Fin0.ConvergentSectionsHaveConjugateTerms l W S s

end G
end PadicSections
