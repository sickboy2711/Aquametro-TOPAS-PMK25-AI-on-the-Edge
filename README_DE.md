# Aquametro TOPAS PMK 25 – AI on the Edge mit indirekter LED-Beleuchtung

[English](README.md) | **Deutsch**

**Öffentliche V1.0 (Pre-release) · Hardware-Revision V11.9l · 03.12.2026**

3D-druckbares Kameragehäuse für die optische Auslesung eines mechanischen Aquametro TOPAS PMK 25 mit ESP32-CAM und [AI on the Edge Device](https://github.com/jomjol/AI-on-the-edge-device). Die Konstruktion wird auf den vorhandenen Wasserzähler aufgesteckt; am Zähler selbst sind keine Änderungen erforderlich.

[Montageanleitung (Deutsch PDF)](docs/Montageanleitung_DE.pdf) · [Assembly manual (English PDF)](docs/Assembly_Manual_EN.pdf) · [Release-Downloads](https://github.com/sickboy2711/Aquametro-TOPAS-PMK25-AI-on-the-Edge/releases/tag/v1.0.0)

## Beleuchtung im Praxistest – Vorher/Nachher

Erste Kameraaufnahme vom 03.12.2026 mit zwei gegenüberliegenden WS2812B-LEDs und indirekter Beleuchtung im Vergleich zur ursprünglichen Beleuchtung.

![Vorher-Nachher-Vergleich der Beleuchtung](docs/images/lighting-comparison.png)

- Gleichmässigere Ausleuchtung und deutlich weniger störende Reflexionen im Ablesebereich.
- Rollenziffern, analoge Zeiger und rote Drehscheibe sind besser erkennbar.
- Kleine Restreflexionen sind weiterhin sichtbar.

Die Bilder zeigen unterschiedliche Kameraausrichtungen und sind kein standardisierter messtechnischer Vergleich. Die langfristige Zuverlässigkeit der automatischen Ablesung ist noch nicht bestätigt.

## 1. Hintergrund und Funktionsprinzip

Die direkt neben dem Kameraobjektiv angeordnete Blitz-LED kann auf der transparenten Zählerabdeckung störende Reflexionen erzeugen. Bei einem TOPAS PMK 25 (Baujahr 2001) war zudem die Ausleuchtung der drei analogen Zeiger ungleichmässig. Die vorliegende Konstruktion soll diese Probleme durch zwei seitlich angeordnete, indirekte Lichtquellen reduzieren.

Zwei WS2812B-Module sitzen in austauschbaren rechteckigen Schlitten ausserhalb des zentralen Sichtkanals. Die LEDs strahlen nach oben auf mattweisse Papierreflektoren. Das gestreute Licht fällt durch die Öffnungen auf das Zifferblatt. Die externe Beleuchtung wird von der vorhandenen Firmware gesteuert; eine zusätzliche Steuerung ist nicht vorgesehen.

Das Grundgehäuse ist speziell auf den genannten TOPAS-Zähler abgestimmt. Andere Zählermodelle und Kameravarianten sind nicht geprüft. Die Konstruktion verwendet die ESP-Box und deren Cover aus dem Modell von Thomas (siehe [Quellen und Lizenzen](QUELLEN.md)).

![Verlängerungsadapter mit LED-Schlitten, CAD-Ansicht](docs/images/adapter.png)

> **Projektstatus:** Die LED- und Schlittenpassungen wurden mit gedruckten Lehren ermittelt. V11.9l ist der aktuelle Konstruktionsstand, noch keine vollständig praktisch abgenommene Version. Ein erster Kameratest mit indirekter Beleuchtung zeigt eine optische Verbesserung. Die vollständige mechanische Abnahme, Lichtdichtigkeit und langfristige Erkennungsqualität bleiben zu bestätigen.

## 2. Druckdateien

Fünf STL-Modelle ergeben sechs Druckteile. Alle Masse in mm; die Abmessungen sind CAD-Nennwerte.

![Druckteile und Druckorientierung](docs/images/drucklagen.png)

| Datei | Anzahl | Druckorientierung |
|---|---:|---|
| [Grundgehäuse V10](STL/01_TOPAS_V10_Grundgehaeuse.stl) | 1 | Kameraseite auf dem Druckbett; bereits um 180° gedreht |
| [Verlängerung V11.9l](STL/02_TOPAS_V11_9l_Verlaengerung.stl) | 1 | Normale Einbaulage, zählerseitige Aufnahme unten |
| [LED-Schlitten V11.9l](STL/03_TOPAS_V11_9l_LED_Schlitten.stl) | 2 | Flacher Körper auf dem Druckbett, rechteckige Blende senkrecht |
| [ESPbox1 – Thomas](STL/04_ESPbox1_Thomas.stl) | 1 | Originalorientierung, auf Z=0 verschoben |
| [ESPbox-cover – Thomas](STL/05_ESPbox-cover_Thomas.stl) | 1 | Originalorientierung |

### Druckeinstellungen

Ausgangsprofil: FlashForge Adventurer 3, FlashPrint, schwarzes Purefill PLA, Schichthöhe 0,20 mm. Brim 5 mm für Grundgehäuse und Verlängerung, 3 mm für die Schlitten; Originalteile nach Bedarf. Raft aus. Die gelieferten STL-Dateien sind bereits ausgerichtet. Die Konstruktion zielt auf supportfreien Druck; insbesondere die Brücke über der Schlittenöffnung und die innere LED-Auflage in der Slicer-Vorschau prüfen. Bei anderen Druckern können Masskorrekturen erforderlich sein.

### Erprobte Passmasse

| Merkmal | CAD-Mass | Status |
|---|---:|---|
| LED-Sitz | Ø 10,30 mm | Passlehre praktisch bestätigt |
| Schlittenführung | 13,00 × 5,60 mm | Passlehre in vertikaler Drucklage praktisch bestätigt |
| Spiel Schlittenführung | 0,30 mm je Seite | Aus gewählter Passlehre |
| Neue rechteckige Blende | Aufnahmebreite 14,90 mm | Rechnerisch geprüft, noch nicht praktisch bestätigt |
| Rückseitiger Kabelschlitz | 1,50 mm | Konstruktionsstand |
| Lötfreiräume | 4,50 mm | Konstruktionsstand |
| Öffnung unter LED | Ø 8,60 mm | Konstruktionsstand |
| Untere Steckaufnahme der Verlängerung | Ø 74,30 mm | CAD-Nennmass |
| Bauteilhöhe Verlängerung | 40,75 mm | Effektive Verlängerung ca. 30 mm |

Die 30 mm sind die zusätzliche Einbauhöhe, nicht die gesamte Höhe des Druckteils. Die montierte Gesamthöhe inklusive Cover ist noch nicht vermessen.

## 3. Stückliste

| Anzahl | Komponente | Spezifikation |
|---:|---|---|
| 1 | ESP32-CAM | OV2640-Kamera |
| 1 | ESP32-CAM-MB | Micro-USB-Programmier-/Versorgungsboard |
| 1 | microSD-Karte | Für AI on the Edge Device |
| 2 | RGB-LED | WS2812B, 5 V, runde Platine ca. Ø 10 mm |
| 1 | Widerstand | 470 Ω, bedrahtet |
| 1 | Elektrolytkondensator | 470 µF / 10 V, ca. Ø 6 × 11 mm, polarisiert |
| 2 | Reflektor | Mattweisses Papier, je 12,5 × 16,5 mm, z. B. 80 g/m² |
| nach Bedarf | Litzen, Isolierung | Flexible Litzen ca. Ø 1 mm aussen; Schrumpfschlauch; dünnes doppelseitiges Klebeband für Papier |
| 1 | USB-Netzteil und Kabel | Stabile 5 V; z. B. 2 A Nennstrom |
| 6 | Druckteile | Siehe Abschnitt 2 |

## 4. Montage

1. Papierreflektoren zuschneiden und plan an die schrägen Dächer der beiden Lichttaschen kleben. Das Papier darf nicht in den Kamerasichtkanal hineinragen.
2. LEDs und übrige Elektronik zunächst ausserhalb des Gehäuses nach Abschnitt 5 verlöten. Alle blanken Lötverbindungen isolieren.
3. Die Litzen nacheinander seitlich durch den 1,5-mm-Schlitz in den Schlitten legen. Die 4,5-mm-Aussparungen lassen Freiraum für die Lötstellen. Die LEDs ohne übermässigen Druck in die runden Aufnahmen einsetzen.
4. Beide Schlitten von aussen einschieben. Die LEDs müssen in Einbaulage nach oben zum jeweiligen Reflektor strahlen.
5. Die Verlängerung auf das Grundgehäuse setzen. Kamera mit MB-Board in der ESP-Box montieren, anschliessend ESP-Box und Cover aufsetzen. Kabel nicht zwischen Steckflächen einklemmen.
6. Grundgehäuse auf den Wasserzähler setzen; Zählerdeckel und Scharnier unverändert lassen. Kamera auf das Zifferblatt ausrichten.

![LED-Schlitten – tatsächliche CAD-Geometrie](docs/images/led-schlitten.png)

Die Version V11.9l enthält bewusst **keine integrierten Elektronikhalter und keine zusätzlichen äusseren Kabelkanäle**. Kondensator, Widerstand und Kabel müssen separat ausserhalb des Sichtkanals isoliert und so befestigt werden, dass kein Zug auf den Lötstellen entsteht. Der endgültige Kabeldurchtritt in die geschlossene ESP-Box ist noch nicht validiert.

## 5. Verdrahtung

Die beiden WS2812B erhalten 5 V und GND parallel. Die Datenleitung wird von der ESP32-CAM über den Vorwiderstand zum Eingang der ersten LED und vom Ausgang der ersten zum Eingang der zweiten LED geführt.

![Schaltplan: zwei WS2812B mit gemeinsamer Versorgung und Daten in Reihe](docs/images/schaltplan.png)

| Von | Nach |
|---|---|
| ESP32-CAM 5 V | LED 1 5 V, LED 2 5 V, Kondensator Plus |
| ESP32-CAM GND | LED 1 GND, LED 2 GND, Kondensator Minus |
| GPIO12 | 470 Ω in Reihe → DIN von LED 1 |
| DOUT von LED 1 | DIN von LED 2 |
| DOUT von LED 2 | Nicht anschliessen |

Rot = 5 V; Schwarz = GND; Grün = Daten (empfohlene Farbcodierung). Kondensator nahe LED 1 zwischen 5 V und GND anschliessen, nicht in Reihe. Minusstreifen des Elektrolytkondensators beachten. Leitungen von LED 1 zu LED 2 von der Kameraseite aus im Uhrzeigersinn führen; ausreichende Kabelbögen vorsehen.

![Anschlusspositionen der verwendeten ESP32-CAM – technische Nachzeichnung](docs/images/esp32-anschluesse.png)

Die Abbildung zeigt die Anschlusspositionen des im Projekt verwendeten Boardtyps. Die tatsächliche Beschriftung auf der jeweiligen ESP32-CAM vor dem Löten kontrollieren.

![Rückseite eines verwendeten WS2812B-Moduls](docs/images/led-anschluesse.jpg)

Die beiden Seiten der LED-Platine besitzen Versorgungspads und unterschiedliche Datenpads (DIN bzw. DOUT). Pfeilrichtung und Beschriftung prüfen; bei der letzten LED bleibt DOUT frei.

**Elektrische Hinweise:** Vor dem Löten die USB-Versorgung trennen. GPIO12 ist ein 3,3-V-Logiksignal und ein Boot-Strapping-Pin; niemals direkt mit 5 V verbinden. GPIO12 muss für die externe LED verfügbar sein (SD-Betrieb im 1-Bit-Modus). Der Aufbau ist ohne Pegelwandler vorgesehen. Die direkte 3,3-V-Ansteuerung von mit 5 V versorgten WS2812B kann je nach Chipvariante ausserhalb der garantierten Logikpegel liegen. Bei instabilem Betrieb Versorgung, Masse und Signal prüfen; gegebenenfalls einen geeigneten 3,3-V-zu-5-V-Pegelwandler verwenden. Vor dem Einschalten Polarität und Kurzschlussfreiheit kontrollieren.

## 6. AI on the Edge konfigurieren

Ausgangsfirmware im Projekt: v16.1.0. Keine spezielle Firmware nötig. Vor Änderungen eine Sicherung der vorhandenen Konfiguration erstellen. In der Weboberfläche die GPIO-Einstellungen aktivieren (ggf. Expertenoptionen einblenden).

| Einstellung | Wert / Empfehlung |
|---|---|
| GPIO Settings | Aktivieren |
| GPIO 12 state | Externe WS281x-Blitzbeleuchtung (`extern flash light ws281x ...`) |
| LED-Type | WS2812 / WS2812B, entsprechend der angebotenen Auswahl |
| Numbers of LED / LEDNumbers | 2 |
| LED Color / LEDColor | RGB 80 / 80 / 80 als Startwert (0–255 je Kanal) |
| GPIO4 / interner Blitz | Deaktiviert lassen |

Die Standardfirmware regelt beide LEDs gemeinsam; separate Helligkeitswerte je LED sind nicht vorgesehen. RGB 80/80/80 ist ein vorgeschlagener Startwert, kein bestätigter optimaler Wert für diesen Zähler.

Speichern, ggf. neu starten und eine manuelle Messung auslösen. Beide LEDs müssen während der Aufnahme leuchten. Helligkeit schrittweise anpassen, bis Rollenziffern und alle drei analogen Zeiger klar erkennbar sind. Reflexionen und Schatten kontrollieren. Referenzbild und Alignment-Marker bei Bedarf aktualisieren; ROIs erst danach überprüfen und nur bei tatsächlicher Lageabweichung ändern. Mehrere Messzyklen mit und ohne Wasserverbrauch kontrollieren.

Für die Übergabe an Home Assistant können die vorhandenen MQTT- und Discovery-Funktionen der Firmware verwendet werden. Die korrekten Einheiten und Dezimalstellen sind am realen Zähler zu überprüfen; individuelle Netzwerkeinstellungen sind nicht Teil dieses Projekts.

Weiterführende Dokumentation: [External LED](https://jomjol.github.io/AI-on-the-edge-device-docs/External-LED/) · [Parameters](https://jomjol.github.io/AI-on-the-edge-device-docs/Parameters/) · [AI on the Edge Device](https://github.com/jomjol/AI-on-the-edge-device).

## 7. Validierung und bekannte Grenzen

- Alle fünf im Paket enthaltenen STL-Netze wurden zuvor auf Geschlossenheit und zusammenhängende Geometrie geprüft.
- Die früheren V10-Steckverbindungen bilden die mechanische Referenz. Die Passlehren bestätigen LED-Sitz und Schlittenführung unter den verwendeten Druckbedingungen.
- Die Einschubprüfung der neuen Blende erfolgte rechnerisch ohne angelötete Leitungen. Praktische Passung der rechteckigen Blende, Druckqualität der Brücke und vollständiger Kabelbaum bleiben offen.
- Der erste Kameratest zeigt eine gleichmässigere Ausleuchtung und weniger störende Reflexionen. Eine verbesserte automatische Erkennungsrate und vollständige Spiegelungsfreiheit sind noch nicht nachgewiesen.
- Andere Zähler, ESP32-CAM-Varianten und Druckprofile sind nicht validiert. Der Aufbau ist kein geeichtes Messgerät und ersetzt nicht die Ablesung des offiziellen Zählers.

## 8. Quellen, Lizenz und CAD

Die Konstruktion baut auf fremden und projektspezifischen Modellen auf. Die ESP-Box und das Cover stammen aus [water meter – AI on the edge – 50mm](https://www.printables.com/model/315643-water-meter-ai-on-the-edge-50mm) von **Thomas**, veröffentlicht am 13.11.2022 unter [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Die zugrunde liegenden Remixes und Änderungen sind in [QUELLEN.md](QUELLEN.md) dokumentiert.

Die eigenen schutzfähigen Konstruktionsbeiträge und die eigene Dokumentation werden unter [CC BY-NC 4.0](https://creativecommons.org/licenses/by-nc/4.0/) bereitgestellt. Kommerzielle Nutzung dieser Beiträge erfordert eine gesonderte Erlaubnis. Fremdmodelle und darin enthaltene fremde Beiträge behalten ihre ursprüngliche Lizenz, insbesondere CC BY 4.0 für die ESP-Box und das Cover von Thomas. Details und Namensnennung: [LIZENZHINWEIS.md](LIZENZHINWEIS.md) und [QUELLEN.md](QUELLEN.md).

Die [OpenSCAD-Quelle](CAD/V11_9l.scad) der Verlängerung und des Schlittens liegt zusammen mit dem benötigten Basis-STL im Ordner `CAD`. Sie beschreibt die Geometrie in Einbaulage; für den Druck sind die bereitgestellten STL-Dateien massgebend (insbesondere die endgültige Schlittenorientierung). Eine vollständige parametrische Quelle der Fremdteile ist nicht enthalten; sie ist gegebenenfalls beim Originalmodell erhältlich.
