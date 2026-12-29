import Mathlib
import ArtinConjecture.GaloisFields.Families.FrobeniusRoots.Reduction
import ArtinConjecture.GaloisFields.Families.FrobeniusRoots.PrincipalUnitPowers
import ArtinConjecture.GaloisFields.Families.FrobeniusRoots.ResiduallyTrivial
import ArtinConjecture.GaloisFields.Families.FrobeniusRoots.FrobeniusPower
import ArtinConjecture.GaloisFields.Families.FrobeniusRoots.CentralHeckeEigenvalue
import ArtinConjecture.GaloisFields.Families.FrobeniusRoots.Tempered
import ArtinConjecture.GaloisFields.Families.FrobeniusRoots.PrincipalRoots
import ArtinConjecture.GaloisFields.Families.FrobeniusRoots.PrincipalValues
import ArtinConjecture.GaloisFields.Parts.Rootsj
import ArtinConjecture.GaloisFields.Families.FrobeniusRoots.ResidueDegreeCoprime

set_option autoImplicit false

noncomputable section
namespace ArtinGaloisProofs.FrobeniusEigenvalueRoots₂

theorem rootsStep_of_inputs (hSR : ArtinGalois.TopN.SatRec) (hLE : ArtinGalois.TopN.LocExists) : ArtinGalois.BNodes34.RootsStep := by
  unfold ArtinGalois.BNodes34.RootsStep
  exact rootsStep_of_pieces eigPow prinInj unitAt r1Facts (rootsAtY locRed psiPrin) (frobUp resDegCop)
    (temperedFrobeniusEigenvaluesNormOne_of hSR hLE)

end ArtinGaloisProofs.FrobeniusEigenvalueRoots₂
