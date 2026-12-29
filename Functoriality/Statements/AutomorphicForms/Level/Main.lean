import Functoriality.Statements.Assembly.LocalGlobal.Conductors
import Functoriality.Statements.AutomorphicForms.Level.CongruenceSubgroup
import Functoriality.Statements.AutomorphicForms.Level.FixedVectors
import Functoriality.Statements.AutomorphicForms.Level.LevelEqConductor
namespace WeilDeligneDictionary
theorem levelsS (S : AutomorphicRepresentationsGL.SupercuspidalCorrespondenceExists) : Levels := levels S isoCond kSub local_global_fixed_vectors (conductorsS S)
end WeilDeligneDictionary
