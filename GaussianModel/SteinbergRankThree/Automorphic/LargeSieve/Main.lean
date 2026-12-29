import GaussianModel.SteinbergRankThree.Automorphic.LargeSieve.PrimitiveCharacters
import GaussianModel.SteinbergRankThree.Automorphic.LargeSieve.Hybrid.Main
import GaussianModel.SteinbergRankThree.Automorphic.LargeSieve.DivisorSwitching.Main

namespace SteinbergRankThree.Analysis.Sieve

variable {F : Type} [Field F] [NumberField F] [NumberField.IsTotallyReal F]

instance hasHeckeFamilyEstimates₂ : HasHeckeFamilyEstimates F where

example : HasSieve F := inferInstance

end SteinbergRankThree.Analysis.Sieve
