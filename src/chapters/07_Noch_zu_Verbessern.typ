#import "../components/formatting.typ": clickable_link, needsCite, todo, needsSpelling
== Ausblick: Automatisierung der verbleibenden manuellen Schritte

Zwei Schritte der Client-Installation laufen derzeit noch manuell ab. Zum einen werden im Assistenten des Installers Zielverzeichnis, Komponenten, Client-Typ und Datenquelle von Hand ausgewählt. Zum anderen muss nach der Installation in der Datei `LH.DiaMon3D.exe.config` der Eintrag `ServerBaseUrl` auf `https://vnts-50006-p.hhla-ad.local:18275/` geändert werden [@Neue-Anleitung]. Da beide Schritte auf allen Arbeitsplätzen der Domäne gleich sind, lassen sie sich automatisieren.

Für die Verteilung bietet sich die Softwareinstallation über Gruppenrichtlinien im Active Directory an. Dabei wird das Installationspaket auf einer Netzwerkfreigabe abgelegt und den Computern über eine Gruppenrichtlinie zugewiesen. Beim nächsten Start installiert der Computer die Software automatisch und für alle Benutzer @mslearngposoftware. Der Assistent wird dabei nicht angezeigt, sodass die bisher manuell gewählten Einstellungen bereits im Paket vorgegeben sein müssen. Die Softwareinstallation per Gruppenrichtlinie ist für Windows-Installer-Pakete (MSI) ausgelegt, welches DiaMon3D ist @mslearngposoftware.

Die Konfigurationsdatei muss nach der Installation nicht mehr von Hand bearbeitet werden. Stattdessen wird eine vorbereitete Datei mit der korrekten `ServerBaseUrl` zentral abgelegt und nach der Installation in das Programmverzeichnis kopiert. Auch das lässt sich über Gruppenrichtlinien umsetzen, denn die Gruppenrichtlinieneinstellungen (Group Policy Preferences) enthalten ein Element zum Kopieren und Ersetzen von Dateien @mslearngpp. 

Mit diesem Vorgehen wäre die Installation vollständig ohne Eingriffe am Arbeitsplatz möglich. Weil alle Vorgaben zentral in den Gruppenrichtlinien liegen, ist zudem jederzeit nachvollziehbar, welche Version und welche Konfiguration auf den Arbeitsplätzen eingesetzt werden.
