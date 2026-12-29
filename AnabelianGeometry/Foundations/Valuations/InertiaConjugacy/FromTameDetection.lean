import AnabelianGeometry.Foundations.Valuations.InertiaConjugacy.Part01
import AnabelianGeometry.Foundations.Valuations.InertiaConjugacy.FiniteLevelDetection
import AnabelianGeometry.Foundations.Valuations.WildInertia.Subgroup
import AnabelianGeometry.Foundations.Valuations.WildInertia.Commutators
import AnabelianGeometry.Foundations.Valuations.WildInertia.ProPIsWild

namespace PadicSections
namespace G

theorem wildConjugacyOnFinsets_of_tameInertiaDetection {p : ℕ} {ka E A : Type} [Field ka] [Field E] [Field A] [Algebra E A]
    [Algebra ka E] (r : ℕ) [Fact r.Prime] (hT : TameInertiaDetection p ka E A r) :
    WildConjugacyToKummerPowerOnFinsets p ka E A r :=
  inertiaConjugacy_lemma1 r (wildInertiaNormalSubgroup_holds p ka E A) (inertiaCommutatorIsWild_holds p ka E A)
    (finiteLevelInertiaDetection_of_tame_of_wild r hT (proP_inertia_is_wild p ka)) (wildInertiaIsProP_holds p ka E A)

end G
end PadicSections
