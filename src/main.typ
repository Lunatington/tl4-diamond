// Imports
#import "components/transfer_paper.typ": transfer_paper

#show: transfer_paper.with(
	language: "de",
  "3",
	"13445",
	"Dokumentation und Optimierung der IT-Betrieblichen Integration eines CMS (Crane Management System) am HHLA-CTA",
	"Technische Informatik, T23a",
	appendix_content: include "chapters/99_appendix.typ",
	sperrvermerk_text: [
    Die vorliegende Hausarbeit mit dem Titel *```„Dokumentation und Optimierung der IT-Betrieblichen Integration eines CMS (Crane Management System) am HHLA-CTA"```* enthält vertrauliche Informationen des Unternehmens *```"Hamburger Hafen und Logistik AG"```* und ist ausschließlich zur Einsicht durch die prüfenden Personen der Nordakademie bestimmt.

		Eine Veröffentlichung, Vervielfältigung oder Weitergabe der Arbeit – auch in Auszügen – ist ohne ausdrückliche schriftliche Genehmigung des Unternehmens sowie der Autorin untersagt.

		*Dieser Sperrvermerk gilt auf unbestimmte Zeit.*

		Diese Arbeit wird ausschließlich zu Prüfungszwecken vorgelegt. Nach Abschluss des Prüfungsverfahrens ist die Arbeit vertraulich zu behandeln und nicht zugänglich zu machen.

		Hamburg, ```09.12.2026```

  ],
)

// --- Include content here ---
#include "chapters/01_Unternehmensvorstellung.typ"
#include "chapters/02_Definitionen.typ"
#include "chapters/03.5_Diamond_Input.typ"
#include "chapters/03_Problemvorstellung.typ"
#include "chapters/04_Moeglichkeiten.typ"
#include "chapters/05_Probleme_beim_Loesen.typ"
#include "chapters/06_Lösung per Zertifikat.typ"
#include "chapters/07_Noch_zu_Verbessern.typ"
#include "chapters/08_Fazit.typ"
//#include "chapters/C2.typ"
//#include "chapters/C3.typ"
//#include "chapters/C4.typ"
//#include "chapters/C5.typ"
//#include "chapters/C6.typ"
//#include "chapters/C7.typ"
//#include "chapters/01_chapter.typ"
//#include "chapters/02_chapter.typ"
//#include "chapters/03_chapter.typ"
