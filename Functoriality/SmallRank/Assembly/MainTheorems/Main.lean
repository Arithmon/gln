import Functoriality.SmallRank.Assembly.MainTheorems.SelbergRamanujan
import Functoriality.SmallRank.PadicGroups.LocalLanglands.MainTheorems
import Functoriality.SmallRank.AutomorphicForms.RamanujanSelbergGL2.PrincipalSeriesExponent
import Functoriality.SmallRank.LFunctions.ArtinConjecture.Main
import Functoriality.SmallRank.Assembly.CuspForms.Main
import Functoriality.SmallRank.Assembly.CuspForms.DefinitionComparison
namespace FinalTheorems
theorem theoremC : RamanujanSelberg.TotallyRealFunctorialityTheorem := RamanujanSelberg.main
theorem gl2 : GT.Main := GT.main
theorem gl2Mod : GT.MainMod := GT.mainMod
theorem artin : ArtinSatoTate.Artin := ArtinSatoTate.artin
theorem dedekind : ArtinSatoTate.Dedekind := ArtinSatoTate.dedekind
theorem satoTate : ArtinSatoTate.SatoTate := ArtinSatoTate.satoTate
theorem theoremCX : TotallyRealAndCMFunctoriality.FunctorialityTheorems := LocalLanglandsCorrespondence.Top.theoremC
theorem localLanglands : AutomorphicRepresentationsGL.SupercuspidalCorrespondenceExists := LocalLanglandsCorrespondence.Top.localLanglands_supercuspidal
end FinalTheorems
