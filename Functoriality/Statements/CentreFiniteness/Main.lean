import Functoriality.Statements.CentreFiniteness.Assembly
import Functoriality.Statements.CentreFiniteness.Places
import Functoriality.Statements.CentreFiniteness.LieDerivativeCoordinates
import Functoriality.Statements.CentreFiniteness.FiltrationSymbols
import Functoriality.Statements.CentreFiniteness.InvariantPolynomials
import Functoriality.Statements.CentreFiniteness.LieDerivativeCommutator
import Functoriality.Statements.CentreFiniteness.CapelliSymbols
import Functoriality.Statements.CentreFiniteness.ProductSymbols
import Functoriality.Statements.CentreFiniteness.RealFormZariskiDensity
import Functoriality.Statements.CentreFiniteness.SymmetricInvariants
open AutomorphicRepComparison.Z in
theorem AutomorphicRepComparison.centreCheck : AutomorphicRepresentation.CentreCheck :=
  zM (zA (z1 rF z1a) (z2 rF) z3a z3c) zE z3b (zL1 zL0) (zL2 zL0) (placeCentreFiniteness_holds zL0)
