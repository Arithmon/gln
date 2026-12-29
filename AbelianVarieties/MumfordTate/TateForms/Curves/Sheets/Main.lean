import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.FixedElements
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.Finiteness
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.PrimitiveElement
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.Norm
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.Presentation
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.DeckTransformations
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.Series
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.InverseInduction
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.InverseNumerators
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.Inverse
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.SheetSums
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.GaloisAction
import AbelianVarieties.MumfordTate.TateForms.Curves.Sheets.Entries

namespace MumfordTateTateForms.LU
theorem oPres' : SmallPolynomialPresentation := oPres oFin oPrim oNorm
theorem oInv' : SheetInverseStatement := oInv sheetInverseFirstPart_holds sheetInverseNumerators_holds
theorem oEnt' : EntriesAtConjugatePoints := oEnt oPres' oSer (oGal oFix oDeck)
end MumfordTateTateForms.LU
