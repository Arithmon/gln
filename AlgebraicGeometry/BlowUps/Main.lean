import AlgebraicGeometry.BlowUps.BoundaryLocus
import AlgebraicGeometry.BlowUps.StandardCharts
import AlgebraicGeometry.BlowUps.Generators
import AlgebraicGeometry.BlowUps.RatioCharts
import AlgebraicGeometry.BlowUps.ProjectivityCriterion

universe u

namespace BlowUps

theorem bp : BlowUpPreservesProjective.{u} := blowUpPreservesProjective_of_charts blowup out gen up in_

theorem chow : FlatteningTheory.HeadChowNoeth.{u} := FlatteningTheory.Chow.headNoeth

end BlowUps
