import ArtinConjecture.GaloisFields.Families.LevelSubgroups.CongruenceBound
import ArtinConjecture.GaloisFields.Statements.CochainOperators.ClosedForms
set_option autoImplicit false
namespace ArtinGalois.Fam
theorem levelHasTorsionFreeFactorAllBases_holds : LevelHasTorsionFreeFactorAllBases := fun B => @levelHasTorsionFreeFactor_holds B
end ArtinGalois.Fam
