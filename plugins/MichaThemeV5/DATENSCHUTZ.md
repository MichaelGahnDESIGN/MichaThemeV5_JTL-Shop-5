# Datenschutz: MichaThemeV5 Plugin (JTL-Shop 5)

**Entwurf, bitte anwaltlich prüfen lassen.** Grundlage ist nur der Programmcode. Was auf den Gegenstellen (Servern) passiert, wurde nicht geprüft.

## Kurz gesagt

- Das Plugin ist für die Verwaltung des Templates da. Besucher- und Kundendaten werden laut Code nicht an andere Stellen gesendet.
- Die Meldung „Installation melden“ an theme.michael-gahn.de ist **ab Werk eingeschaltet**.
- Ein eingetragener Lizenzcode wird beim Anbieter geprüft.

## Welche Daten werden gespeichert?

| Daten | Wo |
|---|---|
| Template-Einstellungen, gegebenenfalls Lizenzcode | Shop-Datenbank |
| Zufällige Installations-ID, Schlüssel, Zeitpunkt der letzten Meldung, Zwischenspeicher | Dateien im Ordner `templates_c` |
| Beispieldaten, nur wenn du den Demo-Import benutzt | Shop-Datenbank, dazu eine Merkliste der angelegten Einträge |
| Bilder für die Liste „Weitere Plugins“ | Ordner `mediafiles/mgd-kit-catalog` |

In der Admin-Sitzung wird außerdem kurz gemerkt, welche Werte beim Speichern angepasst wurden.

## Was passiert beim Deinstallieren?

- Der Eintrag auf der Plattform wird gelöscht (wenn sie erreichbar ist).
- Wählst du „Daten löschen“: Datenordner und Katalogbilder werden entfernt. Was JTL-Shop mit den Einstellungen macht und was mit importierten Demodaten passiert, wurde nicht geprüft.
- Wählst du „Daten behalten“: die Daten bleiben im Shop.

## Was geht wohin?

Alle Verbindungen in dieser Tabelle startet der Server deines Shops. Die Gegenstelle sieht dabei technisch bedingt die IP-Adresse des Servers und eine Programmkennung.

| Zweck und Zeitpunkt | Ziel-Adresse | Gesendete Angaben |
|---|---|---|
| Installation melden: beim Installieren, Aktivieren, Aktualisieren, dann höchstens 1x am Tag in der Verwaltung | `https://theme.michael-gahn.de/api/v1/updates/michatheme-v5.json` | Installations-ID, Shopsystem, Shop-Domain, Plugin-Version, später zusätzlich der vergebene Schlüssel |
| Abmelden: Schalter aus oder Deinstallation | `https://theme.michael-gahn.de/api/v1/installs` | Produktname, Installations-ID, Schlüssel |
| Update-Prüfung | `https://theme.michael-gahn.de/plugin-updates/michatheme-v5.json` | keine Shopdaten |
| Update herunterladen, nur auf Klick | github.com | keine Shopdaten |
| Liste „Weitere Plugins“ samt Bildern | `https://theme.michael-gahn.de/api/v1/recommendations/jtl5.json` | keine Shopdaten |
| Konto verbinden: Statusabfrage in der Übersicht, Verbinden und Trennen | `https://theme.michael-gahn.de/api/connect/…` | Produktname, Installations-ID, Schlüssel. Beim Verbinden ruft die Plattform zur Bestätigung deinen Shop auf. |
| Lizenzprüfung, nur mit eingetragenem Lizenzcode | `https://theme.michael-gahn.de/api/license/verify` | Lizenzcode und Shop-Domain |

Eine Feedback-Funktion wurde im Code nicht gefunden.

**Abschalten:** In der Verwaltung des Plugins den Schalter „Installation melden“ ausschalten. Die Lizenzprüfung läuft nur, solange ein Lizenzcode eingetragen ist.

## Cookies und Browser-Speicher

- Shop-Besucher: nichts durch das Plugin selbst. Für das Aussehen im Shop siehe Datenschutz-Datei des Templates.
- Verwaltung: Im Browser (localStorage) werden Expertenmodus, Farbpalette und Hell/Dunkel-Wahl gemerkt.

## Textbaustein für die Datenschutzerklärung

Für Besucher ist durch dieses Plugin allein kein eigener Abschnitt nötig (bitte prüfen lassen). Für das Template gibt es einen eigenen Textbaustein. Für dein Verzeichnis der Verarbeitungen:

> Verantwortlich: [Name und Anschrift]. Verwaltung des Shop-Designs. Übermittlung von Shop-Domain, Installations-ID, Versionsangaben und gegebenenfalls Lizenzcode an theme.michael-gahn.de zur Update-Versorgung und Lizenzprüfung.

## Nicht geprüft

- Speicherdauer, Protokolle und Empfänger auf theme.michael-gahn.de und github.com.
- Das Plugin enthält eine ältere Fassung des gemeinsamen Grundbausteins (1.24). Die Ziel-Adressen sind im Code belegt, die gesendeten Felder wurden an der Fassung 1.25 abgelesen und hier nicht einzeln nachgeprüft.
