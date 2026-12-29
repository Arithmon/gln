import Reciprocity.RegularWeight.Assembly.Reciprocity.GaloisRepresentations
import Reciprocity.RegularWeight.GaloisRepresentations.RankTwoBlocks.Existence
import Reciprocity.RegularWeight.GaloisRepresentations.PolarisedLifting.Main
import Reciprocity.RegularWeight.GaloisRepresentations.RankTwoBlocks.DualTateModulePairing
namespace ReciprocityAssembly
open RegularReciprocity RegularReciprocity.St
theorem fil : DeRhamReciprocity.FIL := DeRhamReciprocity.F.fil_of_pZero FramedDeformation.pZero
theorem pa0 : W0.PotentialAutomorphyPolarised .pcr := DeRhamReciprocity.pa0 fil FramedDeformation.pZero
theorem l1 : L1 := ReciprocityAssembly₂.l1 pa0
end ReciprocityAssembly
