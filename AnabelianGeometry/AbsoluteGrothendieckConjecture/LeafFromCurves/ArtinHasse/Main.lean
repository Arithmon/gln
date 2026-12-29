import AnabelianGeometry.AbsoluteGrothendieckConjecture.LeafFromCurves.ArtinHasse.Integrality
import AnabelianGeometry.AbsoluteGrothendieckConjecture.LeafFromCurves.ArtinHasse.WittExponentialIntegrality

namespace AbsoluteGrothendieck.TiltCurvesLeaf

theorem artinHasseIntegrality_holds₂ (p : ℕ) [Fact p.Prime] : ArtinHasseIntegrality p := artinHasseIntegrality_holds p

theorem artinHasseCurveStep_holds (p : ℕ) [Fact p.Prime] : ArtinHasseCurveStep p := artinHasseCurveStep_of_wittExponential p

end AbsoluteGrothendieck.TiltCurvesLeaf
