import ArtinConjecture.GaloisFields.Statements.DeRhamDuality.StraightSimplexDeRhamMap
import ArtinConjecture.GaloisFields.Topology.CapProduct.Cycle
import ArtinConjecture.GaloisFields.Analysis.StokesOnSimplices.ClosedForms
set_option autoImplicit false

theorem ArtinGalois.Z.capCyc_holds : ArtinGalois.Z.CapCyc := ArtinGalois.Z.capCycJ_holds ArtinGalois.Z.deRhamCochainIsCocycle_holds
