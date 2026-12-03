#import "../components/formatting.typ": clickable_link, needsCite, todo, needsSpelling
= Lösung
== IIS Lösung

Um den Lösungsansatz mit Microsoft IIS umzusetzen, wurde zunächst ein neuen DNS-Eintrag für die DiaMon3D-Installation beantragt. Dieser Eintag sollte *``` cta-prod-diamond```* heißen und auf die gleiche IP-Adresse wie der von Liebherr bereitgestellte Eintrag *``` lcms.diamondserver.intranet```* verweisen: *``` VTNS-50006-p / 10.22.34.15```*.

Danach wurde ein SSL-Zertifikat für den eintrag beantragt, welches benötigt wird, um DiaMon3D zu erreichen und ersetzt das zertifikat von Lienbherr. Das Zertifikat währe so in der Theorie über die HHLA verwaltet worden und hätte einfach an die clients über die HHLA-Infrastruktur verteilt werden können. Leider egaben sich schwierigkeiten solch ein Zertifikat zu erstellen und ebenfalls wurde vom Netzwerkteam der HHLA festgestellt, dass das austasuchen nach ablaufen des Zertifikats mit großem aufwand verbunden währe. Daher konnte die Lösung mit IIS #underline[*nicht umgesetzt*] werden.