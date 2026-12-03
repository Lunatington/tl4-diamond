#import "../components/formatting.typ": clickable_link, needsCite, todo, needsSpelling
== Zukünftige Verbesserungen

Mit der einrichtung eines neuen endpunktes für die DiaMon3D-Installation wurde die installation von vielen manuellen schritten auf nur noch 2 manuelle Schritte reduziert. Zum einen werden im Assistenten des Installers Zielverzeichnis, Komponenten, Client-Typ und Datenquelle von Hand ausgewählt. Zum anderen muss nach der Installation in der Datei `LH.DiaMon3D.exe.config` der Eintrag `ServerBaseUrl` auf `https://vnts-50006-p.hhla-ad.local:18275/` geändert werden [@Alte-Anleitung]. Diese schritte können sich zukünftig auch automatisieren lassen.

Der Installer kann dazu ohne Benutzeroberfläche aufgerufen werden, wobei die Auswahl aus dem Assistenten als Parameter übergeben wird. Bei einem MSI-Paket geschieht das über `msiexec /qn` mit den passenden Eigenschaften @mslearnmsiexec. Die Dialoge deuten allerdings auf ein mit Inno Setup erstelltes Setup hin. Dort übernehmen `/VERYSILENT`, `/DIR`, `/COMPONENTS` und `/TASKS` diese Aufgabe @innosetupcmdline. Ob sich auch Client-Typ und Datenquelle so übergeben lassen, ist mit dem Hersteller zu klären.

#todo("Kopieren der Configurationsdatei")

Die Änderung der Konfigurationsdatei lässt sich mit einem kurzen PowerShell-Skript umsetzen. Da die Datei im XML-Format vorliegt, kann PowerShell sie direkt als XML-Dokument einlesen. Das Skript wählt den Eintrag mit dem Schlüssel `ServerBaseUrl` gezielt aus, ersetzt seinen Wert und speichert die Datei wieder:

```powershell
$pfad = 'D:\DiaMon3D\DiaMon3D Software\DiaMon3D\Client\LH.DiaMon3D.exe.config'
[xml]$config = Get-Content -Path $pfad
$eintrag = $config.SelectSingleNode("//appSettings/add[@key='ServerBaseUrl']")
$eintrag.value = 'https://vnts-50006-p.hhla-ad.local:18275/'
$config.Save($pfad)
```

Anders als bei einer Bearbeitung von Hand wird so nur der vorgesehene Eintrag geändert, und das Ergebnis ist auf jedem Arbeitsplatz gleich. Das Skript kann den Wert nach dem Speichern erneut auslesen und so prüfen, ob die Änderung erfolgreich war. Sollten sich Client-Typ oder Datenquelle nicht als Parameter an den Installer übergeben lassen, können sie auf dieselbe Weise nachträglich gesetzt werden, sofern sie in einer Konfigurationsdatei hinterlegt sind. Installer-Aufruf und Skript können anschließend zu einem Paket zusammengefasst und über die Softwareverteilung des HHLA-AD (Active Directory) verteilt werden.

