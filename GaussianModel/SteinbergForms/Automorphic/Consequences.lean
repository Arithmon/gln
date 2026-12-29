import GaussianModel.SteinbergForms.Automorphic.Main
import GaussianModel.SteinbergForms.Automorphic.StandardLFunction.Main
import GaussianModel.LanglandsGroup.TransferCountabilityGerms
import GaussianModel.Ramanujan.Main

namespace SteinbergForms.Analysis
variable (geometry : Geometry)
include geometry

theorem claims : Statement.Claims := geometry.claims RamanujanBound.Main.ramanujan

theorem virtualCovers : Statement.VirtualCovers := geometry.virtualCovers

end SteinbergForms.Analysis
