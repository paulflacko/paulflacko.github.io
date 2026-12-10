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

| Werkzeug | Wofür | Lizenz | Quellcode | Selbst hosten / anpassen |
|---|---|---|---|---|
| draw.io | Diagramme, Schaltpläne | Apache-2.0 | [jgraph/drawio](https://github.com/jgraph/drawio) | Fork + GitHub Pages möglich |
| Falstad Circuit | Schaltungssimulation | GPL-2.0 | [sharpie7/circuitjs1](https://github.com/sharpie7/circuitjs1) | statisch hostbar |
| Excalidraw | Skizzen-Whiteboard | MIT | [excalidraw/excalidraw](https://github.com/excalidraw/excalidraw) | frei anpassbar |
| CyberChef | Daten kodieren/analysieren | Apache-2.0 | [gchq/CyberChef](https://github.com/gchq/CyberChef) | läuft selbst auf GitHub Pages |
| OmniTools | 100+ Alltagswerkzeuge | MIT | [iib0011/omni-tools](https://github.com/iib0011/omni-tools) | frei anpassbar (React) |
| BentoPDF | PDF-Werkzeugkasten | AGPL-3.0 | [alam00000/bentopdf](https://github.com/alam00000/bentopdf) | Änderungen müssen öffentlich bleiben |
| IT-Tools | Entwickler-Helfer | GPL-3.0 | [CorentinTh/it-tools](https://github.com/CorentinTh/it-tools) | Änderungen müssen unter GPL bleiben |
| Squoosh | Bildkompression | Apache-2.0 | [GoogleChromeLabs/squoosh](https://github.com/GoogleChromeLabs/squoosh) | frei anpassbar |

**Lizenzen kurz:** MIT und Apache-2.0 erlauben Forken und Verändern fast ohne Auflagen (Lizenz- und Urheberhinweis beibehalten). Bei GPL/AGPL muss ein veröffentlichter, veränderter Fork ebenfalls unter derselben Lizenz mit Quellcode bereitgestellt werden – bei öffentlichen GitHub-Repos ist das automatisch erfüllt.
