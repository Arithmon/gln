import ArtinConjecture.GaloisFields.Statements.FamilyHypotheses.HypothesisReductions
import ArtinConjecture.GaloisFields.Statements.PrincipalSeries.Basic
set_option autoImplicit false
open CategoryTheory Matrix
open scoped Classical
noncomputable section
namespace ArtinGalois.Fam
open DworkFamily.St (Ql)
def LocTrInN : Prop := ArtinGalois.PrincipalSeriesJacquet.GenericMonodromyZeroIsPrincipalSeries → LocTrIn
end ArtinGalois.Fam
