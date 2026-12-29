import AnabelianGeometry.ProPReciprocityLaw.Cusps.Main
import AnabelianGeometry.ProPReciprocityLaw.PrimeTwo.Cusps.ConditionalLaw
import AnabelianGeometry.ProPReciprocityLaw.PrimeTwo.Main

set_option autoImplicit false

namespace MainClauses.AnabelianReciprocity.ProP

theorem proPLawWithCuspsAtEveryPrime : ProPLawWithCuspsAtEveryPrime :=
  haveI := Forms.Rigidity.riemannExistence
  Two.inputs.proPLawWithCuspsAtEveryPrime proPLawWithCusps

end MainClauses.AnabelianReciprocity.ProP
