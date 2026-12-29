import ArtinConjecture.SolubleLayers.Main.LayerFamilies.Weights
import ArtinConjecture.GaloisFields.AutomorphicForms.CuspFormSpan.SphericalCuspidal
import ArtinConjecture.GaloisFields.AutomorphicForms.StrongMultiplicityOne.SatakeParameters
theorem ArtinSoluble.L.Nodes.arch_of (inf : ArtinGalois.TopN2.InfPar') : Main.LayerFamilies.Arch :=
  ⟨inf, fun _ _ _ _ _ h s _ m n => ⟨(ArtinGaloisProofs.F8B_cen.cen_main h s m n).1.1, ArtinGaloisProofs.StrongMultiplicityOneSatake₂.sat_span m⟩⟩
