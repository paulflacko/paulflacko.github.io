# paulflacko.github.io

Startseite für alle meine Web-Apps auf GitHub Pages: https://paulflacko.github.io/

- **Meine Apps** werden automatisch gefunden: Jedes Repo mit aktiviertem GitHub Pages erscheint als Kachel (Titel, Beschreibung und Icon kommen aus der jeweiligen App).
- **Open-Source-Werkzeuge** sind kuratierte fremde Projekte, die ebenfalls im Browser laufen.
- Als App installierbar (PWA), mit Suche.

## Einstellungen

Oben im `<script>` von `index.html`:

| Konstante | Zweck |
|---|---|
| `HIDDEN` | Repos, die nicht angezeigt werden sollen |
| `RENAME` | eigene Anzeigenamen |
| `EXTRA` | eigene Apps außerhalb von GitHub Pages |
| `EXTERNAL` | fremde Open-Source-Werkzeuge |

## Open-Source-Werkzeuge

Achtzehn Open-Source-Projekte laufen als **eigene Kopie** unter `https://paulflacko.github.io/werkzeuge/<name>/`.
Sie werden von [`.github/workflows/pages.yml`](.github/workflows/pages.yml) in einer festen Version aus dem Original-Quellcode gebaut ([`werkzeuge/build.sh`](werkzeuge/build.sh)) und zusammen mit der Startseite veröffentlicht. Jeder Ordner enthält `LIZENZ.txt` und `QUELLE.txt` (Original-Repo + genaue Version).

| Werkzeug | Adresse | Wofür | Lizenz | Original | Anpassung beim Bauen |
|---|---|---|---|---|---|
| draw.io | `/werkzeuge/drawio/` | Diagramme, Schaltpläne | Apache-2.0 | [jgraph/drawio](https://github.com/jgraph/drawio) | keine (nur Web-App-Ordner) |
| Falstad | `/werkzeuge/falstad/circuitjs.html` | Schaltungssimulation | GPL-2.0 | [pfalstad/circuitjs1](https://github.com/pfalstad/circuitjs1) | keine |
| Excalidraw | `/werkzeuge/excalidraw/` | Skizzen-Whiteboard | MIT | [excalidraw/excalidraw](https://github.com/excalidraw/excalidraw) | Unterordner-Pfad, ohne Sentry/Tracking |
| CyberChef | `/werkzeuge/cyberchef/` | Daten kodieren/analysieren | Apache-2.0 | [gchq/CyberChef](https://github.com/gchq/CyberChef) | keine (offizieller Build) |
| OmniTools | `/werkzeuge/omnitools/` | 100+ Alltagswerkzeuge | MIT | [iib0011/omni-tools](https://github.com/iib0011/omni-tools) | Hash-Router, Übersetzungen im Unterordner |
| BentoPDF | `/werkzeuge/bentopdf/` | PDF-Werkzeugkasten | AGPL-3.0 | [alam00000/bentopdf](https://github.com/alam00000/bentopdf) | Unterordner über `BASE_URL` (offiziell unterstützt) |
| IT-Tools | `/werkzeuge/it-tools/` | Netzwerk, Zahlensysteme, Generatoren | GPL-3.0 | [CorentinTh/it-tools](https://github.com/CorentinTh/it-tools) | Hash-Router |
| Squoosh | `/werkzeuge/squoosh/` | Bildkompression | Apache-2.0 | [GoogleChromeLabs/squoosh](https://github.com/GoogleChromeLabs/squoosh) | absolute Pfade auf Unterordner umgeschrieben |
| OpenSCAD | `/werkzeuge/openscad/` | 3D-Modelle per Code (STL für 3D-Druck) | GPL-2.0 | [openscad/openscad-playground](https://github.com/openscad/openscad-playground) | Basis-Adresse über `homepage` |
| KiCanvas | `/werkzeuge/kicanvas/` | KiCad-Schaltpläne/Platinen ansehen | MIT | [theacodes/kicanvas](https://github.com/theacodes/kicanvas) | eigene Startseite mit dem Viewer |
| WaveDrom | `/werkzeuge/wavedrom/editor.html` | Zeitablauf-/Signaldiagramme | MIT | [wavedrom/wavedrom.github.io](https://github.com/wavedrom/wavedrom.github.io) | keine |
| Mermaid | `/werkzeuge/mermaid/` | Diagramme aus Text | MIT | [mermaid-js/mermaid-live-editor](https://github.com/mermaid-js/mermaid-live-editor) | Unterordner über `MERMAID_BASE_PATH`, ohne Statistik |
| miniPaint | `/werkzeuge/minipaint/` | Bildbearbeitung | MIT | [viliusle/miniPaint](https://github.com/viliusle/miniPaint) | keine (offizieller Build) |
| AudioMass | `/werkzeuge/audiomass/` | Audio-Editor | MIT | [pkalogiros/AudioMass](https://github.com/pkalogiros/AudioMass) | keine |
| Serielles Terminal | `/werkzeuge/serial/` | USB/RS232 über Web Serial | Apache-2.0 | [GoogleChromeLabs/serial-terminal](https://github.com/GoogleChromeLabs/serial-terminal) | keine |
| ESP-Flasher | `/werkzeuge/esptool/` | ESP32/ESP8266 flashen | MIT | [adafruit/Adafruit_WebSerial_ESPTool](https://github.com/adafruit/Adafruit_WebSerial_ESPTool) | keine |
| hat.sh | `/werkzeuge/hat-sh/` | Dateien verschlüsseln | MIT | [sh-dv/hat.sh](https://github.com/sh-dv/hat.sh) | Unterordner-Pfade, Download-Adresse des Service Workers |
| Numbat | `/werkzeuge/numbat/` | Rechner mit physikalischen Einheiten | MIT/Apache-2.0 | [sharkdp/numbat](https://github.com/sharkdp/numbat) | keine (WebAssembly-Build) |

**Aktualisieren:** In [`werkzeuge/versionen.env`](werkzeuge/versionen.env) den Commit eines Werkzeugs ändern und committen. Der Workflow baut dann nur dieses Werkzeug neu, die anderen kommen aus dem Cache.

**Lizenzen kurz:** MIT und Apache-2.0 erlauben Kopieren und Verändern fast ohne Auflagen (Lizenz- und Urheberhinweis beibehalten). GPL/AGPL verlangen, dass der Quelltext der veröffentlichten Version verfügbar ist – das erfüllen der Link in `QUELLE.txt` und das öffentliche `build.sh` mit allen Anpassungen.
