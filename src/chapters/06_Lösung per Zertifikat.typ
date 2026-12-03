#import "../components/formatting.typ": clickable_link, needsCite, todo, needsSpelling
== Lösung per Zertifikat

Da der Lösungsweg mit Microsoft IIS nicht umgesetzt werden konnte, wurde überlegt wie das Ziel trotzdem erreicht werden kann. Da ein SSL-Zertifikat für den DNS Eintrag *``` cta-prod-diamond```* nicht erstellt werden konnte, wurde aber festgestllt das für den host *``` 10.22.34.15```* und dem hostnamen *``` VNTS-50006-p.hhla-ad.local```* ein solches Zertifikat vorhanden ist.

Damit könnte man einen neuen endpunkt welcher für HHLA-Clients erreichbar ist, erstellen. Dieser Endpunkt könnte mit dem Hostname Zertifikat, welches dem Windows-Treiber HTTP.sys zugeordnet ist, erreicht werden. Damit währe der Lösungsweg ähnlich wie bei der IIS-Lösung, nur das die Konfiguration nicht über IIS sondern über den Windows-Treiber HTTP.sys erfolgt.

Anfänglich muss dem Windows-Treiber HTTP.sys auf dem Server mitgeteilt werden, welches Zertifikat er für eingehende Verbindungen verwenden soll. HTTP.sys nimmt als Teil des Netzwerk-Subsystems von Windows die Anfragen entgegen, bevor sie eine Anwendung erreichen @mslearniisarch. Die Zuordnung von Zertifikat und Endpunkt erfolgt daher nicht in der Anwendung selbst, sondern in der Konfiguration von HTTP.sys. Das Kommandozeilenwerkzeug `netsh` stellt dafür im Kontext `http` den Befehl `add sslcert` bereit, der eine SSL-Zertifikatsbindung für eine IP-Adresse oder einen Hostnamen und einen Port anlegt @mslearnnetshhttp. In der vorliegenden Installation wird dafür folgender Befehl verwendet:

```Bash
netsh http add sslcert hostnameport=vnts-50006-p.hhla-ad.local:18275
    certhash=<Thumbprint> appid={51403eba-6de7-4b28-871c-37f6b7edd610}
    certstorename=MY
```

Der Parameter `hostnameport` legt fest, für welchen Endpunkt die Bindung gilt. Anders als bei `ipport`, das ein Zertifikat an eine IP-Adresse und einen Port bindet, wird das Zertifikat hier an einen Hostnamen und einen Port gebunden @mslearnnetshhttp. Der Server wählt das Zertifikat damit anhand des Namens aus, den der Client beim Verbindungsaufbau angibt (Server Name Indication). Im vorliegenden Fall ist das der vollqualifizierte Name des Servers in der Active-Directory-Domäne, *`vnts-50006-p.hhla-ad.local`*, zusammen mit dem Port 18275, auf dem der DiaMon3D RCMS bzw. LCMS Dienst erreichbar ist. Der Hostname muss zu dem Namen passen, der im Zertifikat eingetragen ist, da die Clients die Verbindung sonst als nicht vertrauenswürdig ablehnen.

Mit `certhash` wird das Zertifikat über seinen Hashwert, den sogenannten Thumbprint, eindeutig bezeichnet @mslearnnetshhttp. Das Zertifikat muss vorher im Zertifikatsspeicher des lokalen Computers installiert sein, welches bei dem DiaMon3D sevrer der fall ist, da er von der HHLA bereitgestellt wurde. Der Thumbprint vom Zertifikat lässt sich zum Beispiel in der PowerShell mit `Get-ChildItem Cert:\LocalMachine\My` auslesen. Der Parameter `certstorename` gibt an, in welchem Speicher sich das Zertifikat befindet, wobei `MY` für den persönlichen Speicher steht @mslearnnetshhttp. Bei Bindungen über `hostnameport` ist die Angabe in der Praxis notwendig, da die Bindung laut Microsoft ohne `certstorename` fehlschlägt. Standardmäßig ist daher `certstorename=MY` anzugeben @mslearnhttpsys.

Die `appid` ist eine GUID, welche die Anwendung kennzeichnet, der die Bindung zugeordnet ist @mslearnnetshhttp. Sie hat nur informativen Charakter und wird vom Betreiber selbst erzeugt. Wichtig ist lediglich, dass sie eindeutig ist und dauerhaft zu derselben Anwendung gehört, damit sich Bindungen später zuordnen lassen @mslearnhttpsys. In diesem fall zeigt sie auf den DiaMon3D Dienst, der auf dem Server läuft.

Für die Ausführung des Befehls sind Administratorrechte erforderlich @mslearnhttpsys. Ob die Bindung korrekt angelegt wurde, lässt sich mit *`netsh http show sslcert`* prüfen (siehe @beispiel-einrichutng), das die vorhandenen Bindungen auflistet. Mit *`netsh http delete sslcert`* kann eine Bindung wieder entfernt werden, etwa wenn in zukunft ein abgelaufenes Zertifikat ersetzt wird @mslearnnetshhttp.

#figure(
  image("../res/DiamonD Cert prüfen.png", width: 17.5cm),
  caption: "Beispiel Einrichtung Zertifikat (Teilzensiert)",
) <beispiel-einrichutng>
