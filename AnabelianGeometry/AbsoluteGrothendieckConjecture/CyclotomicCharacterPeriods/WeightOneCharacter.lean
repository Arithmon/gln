import AnabelianGeometry.AbsoluteGrothendieckConjecture.CyclotomicCharacterPeriods.CharacterFromPeriods
import AnabelianGeometry.AbsoluteGrothendieckConjecture.CyclotomicCharacterPeriods.Basic
import AnabelianGeometry.AbsoluteGrothendieckConjecture.CyclotomicCharacterPeriods.AdicCompleteness
import AnabelianGeometry.AbsoluteGrothendieckConjecture.CyclotomicCharacterPeriods.ArtinSchreier
import AnabelianGeometry.AbsoluteGrothendieckConjecture.CyclotomicCharacterPeriods.FrobeniusEquations
import AnabelianGeometry.AbsoluteGrothendieckConjecture.CyclotomicCharacterPeriods.ThetaKernel
import AnabelianGeometry.AbsoluteGrothendieckConjecture.CyclotomicCharacterPeriods.ConormalCyclotomicCharacter
import AnabelianGeometry.AbsoluteGrothendieckConjecture.CyclotomicCharacterPeriods.ThetaValues
import AnabelianGeometry.AbsoluteGrothendieckConjecture.CyclotomicCharacterPeriods.ConjugateLimits

namespace AbsoluteGrothendieck.CyclotomicCharacterPeriods

theorem periodsPointwise_holds (p : ℕ) [Fact p.Prime] (k : ℕ) : periodsPointwise p k :=
  have hB : cyclotomicWittMapValues p k := cyclotomicWittMapValues_holds p k
  have hD : cyclotomicWittAdicComplete p k := cyclotomicWittAdicComplete_holds
  have hA : artinSchreierTiltEquations p := artinSchreierTiltEquations_holds p
  have hS : frobeniusEquationSolutions p k := frobeniusEquationSolutions_of_artinSchreier hB hD hA
  have hK : thetaKernelPrincipal p k := thetaKernelPrincipal_of_adicComplete hB hD
  periodsPointwise_of_frobeniusEquationSolutions hB hA hS hK (thetaConormalCyclotomicCharacter_of_kernelPrincipal hB hK) (thetaValuesOfSolutions_of_frobeniusEquationSolutions hB hD hS) conjugateLimitFamily_holds

theorem lubinTatePeriods_holds (p : ℕ) [Fact p.Prime] : LubinTatePeriods p := lubinTatePeriods_of_periodsPointwise (periodsPointwise_holds p)

end AbsoluteGrothendieck.CyclotomicCharacterPeriods
