# Änderungen – MGD Notification Center (JTL-Shop 5)

## [2.5.13] - 2026-12-30

- Baukasten 1.37.0: Updates kommen jetzt direkt von theme.michael-gahn.de. Automatische Updates sind aus, bis du sie mit deinem Konto einschaltest. Von Hand aktualisieren geht immer ohne Konto.

## [2.5.12] - 2026-12-26

- Baukasten 1.34.0: Updates tragen jetzt ein digitales Wasserzeichen, damit Originaldateien erkennbar bleiben. Dein Plugin läuft wie bisher ohne Konto weiter.

## [2.5.11] - 2026-12-24

- Baukasten 1.33.0: Die freiwillige Integritätsmeldung sendet nur noch einen Gesamt-Wert der Programmdateien (keine Dateinamen). Neu: Hinweise zu Lizenz und Diensten. Dein Plugin läuft wie bisher ohne Konto weiter.

## [2.5.10] - 2026-12-16

- Aufräumen: Ein interner Entwurfstext (DATENSCHUTZ.md) liegt nicht mehr im Plugin-Paket. An den Funktionen ändert sich nichts.

## [2.5.9] - 2026-12-16

- Manipulationsschutz: Das Plugin vergleicht einmal am Tag seine Dateien mit dem Original. Weicht etwas ab, bekommst du einen Hinweis im Admin und eine Mail. Es wird nichts abgeschaltet oder gelöscht. Baukasten 1.32.0.

## [2.5.8] - 2026-12-16

- MGD Tools auf dem aktuellen Stand: Umschalter Automatisch/Hell/Dunkel als Icons, „Konto verbinden“ bleibt im Reiter und meldet Erfolg oder Fehler, Lizenz und Anmeldung bleiben bei einem fehlgeschlagenen Update erhalten. Baukasten 1.31.0.

## [2.5.7] - 2026-12-13

- Neues Design für MGD Tools: übersichtlicher Lizenz-Bereich mit „Dein Stand“. Baukasten 1.24.0.

## [2.5.6] - 2026-12-12

- Baukasten 1.23.0: Aufräumarbeiten. Bei JTL-Shop ändert sich nur die Baukasten-Nummer.

## [2.5.5] - 2026-12-03

- Einheitlicher MGD-Seitenkopf und neue Lizenzkarte, Baukasten 1.22.1.

## [2.5.4] - 2026-12-03

- Ruhigeres MGD-Design ohne KI-Look, eigene Primärfarbe auf Knöpfen und Links hell und dunkel lesbar (Baukasten 1.21.9).

## [2.5.3] - 2026-12-03

- Dunkel-Modus: Fokusrahmen im Katalog gut sichtbar (Baukasten 1.21.6).

## [2.5.2] - 2026-12-03

- Dunkel-Modus: Knöpfe auch unter der Maus gut lesbar (Baukasten 1.21.4).

## [2.5.1] - 2026-12-03

- Dunkel-Modus: alle Knöpfe und Schilder gut lesbar, Umschalter größer (Baukasten 1.21.2).

## [2.5.0] - 2026-12-03

- Einheitliches MGD-Design mit Hell/Dunkel und Umschalter, Konto-Karte ganz oben (Baukasten 1.21.1).

## [2.4.0] - 2026-12-02

- Neue Karte Konto: Shop mit dem Kundenkonto auf theme.michael-gahn.de verbinden (Baukasten 1.20.0).

## [2.2.0] - 2026-11-28

- Baukasten 1.17.0: Farbwähler, Updater und Weitere Plugins verbessert.

## [2.1.4] - 2026-11-26

- Baukasten 1.16.1, MGD Tools: Plugins an- und abschalten, Lizenz je Plugin.

## [2.1.3] - 2026-11-26

- MGD Tools: Plugins an- und abschalten, Lizenz je Plugin.

## [2.1.1] - 2026-11-25

- Aktueller Baukasten, einheitliche Version.

## 1.5.0 – 18.11.2026

Neu:

- Das Plugin meldet sich bei theme.michael-gahn.de an: beim Installieren, Aktivieren und Updaten und danach höchstens einmal am Tag im Admin. Gesendet werden nur Plugin, Version, Shopsystem, Domain und eine zufällige ID.
- Der Schalter „Installation bei Michael Gahn DESIGN melden“ steht im Reiter „Updates“. Er ist ab Werk an. Wer ihn abschaltet, dessen Eintrag wird auf der Plattform gelöscht. Das Plugin funktioniert dann genauso weiter.
- Update Client neu aus der Plattform erzeugt.

## 1.4.0 – 14.11.2026

- Versionsangleichung: alle MGD-Themes und -Plugins stehen auf 1.4.0 (höchste gemeinsame Version). Inhaltlich wie 0.7.1.

## 0.7.1 – 13.11.2026

Behoben:

- Meldungen, die im Reiter „Meldungen“ ohne Ablaufdatum gespeichert wurden, erschienen nicht in der Glocke. JTL speicherte das leere Datum als 0000-00-00 statt „kein Datum“. Neue Meldungen speichern jetzt wirklich „kein Datum“, und beim Update repariert eine Migration die schon gespeicherten Meldungen.

## 0.7.0 – 12.11.2026

Neu:

- Reiter „Meldungen“ im Plugin: Meldungen direkt im JTL-Admin schreiben, bearbeiten und archivieren. Öffentlich oder für einen Kunden (Kundennummer oder E-Mail), mit Link, Start- und Ablaufdatum, Entwurf/Veröffentlicht/Archiviert. Im Text sind einfache Formatierung und Links erlaubt, alles andere wird entfernt.
- Die Versionsnummer ist jetzt auf allen Systemen gleich (0.7.0).

Behoben:

- Glocke im Theme: Fehlermeldungen erscheinen jetzt im Fenster „Alle anzeigen“, wenn es offen ist.

## 0.3.0 – 12.11.2026

Neu:

- Einstellungen im Plugin: „Anzahl im Panel“ (3 bis 30) und „Icon der Glocke“ (10 eingebettete Icons, kein Emoji).
- „Alle anzeigen“: unten im Panel öffnet ein Fenster mit allen Meldungen. Überschriften untereinander, ein Klick klappt den ganzen Inhalt samt Links auf.
- „Alle gelesen“ markiert wirklich alle Meldungen.
- „Ausblenden“ je Meldung und „Gelesene ausblenden“. Persönliche Meldungen merkt sich der Shop, öffentliche der Browser.
- Gelesen/Ausblenden läuft über die JTL-Schnittstelle (IO) und nur mit gültigem Sicherheits-Token. Es betrifft nur eigene, gerade sichtbare Meldungen.

- Update-Bereich: Nach dem Download steht jetzt korrekt „Paket heruntergeladen und geprüft (SHA-256, Inhalt)“. Im einfachen Modus gibt es keine Signatur-Prüfung, das wurde vorher falsch angezeigt.

Wichtig: Die neue Glocke steckt im Theme MichaThemeV5 (ab der nächsten Theme-Version). Mit einem älteren Theme bleibt die einfache Liste.

## 0.2.1 – 11.11.2026

Behoben:

- Update-Bereich: Eine veraltete PHP-Funktion (`curl_close`) wird nicht mehr aufgerufen. Unter PHP 8.5 gibt es dadurch keine Warnung mehr.
- Das Download-Paket hat jetzt feste Dateirechte (Ordner 755, Dateien 644). Vorher entstanden beim Entpacken auf manchen Servern gesperrte Ordner (700).

## 0.2.0 – 11.11.2026

Neu:

- Bereich „Updates“ im Plugin-Menü. Das Plugin kann jetzt selbst nachsehen, ob es eine neue Version gibt. Die Prüfung ist zuerst aus und muss einmal eingeschaltet werden. Es wird nie automatisch etwas installiert.
- Bereich „Übersicht“ im Plugin-Menü. Er zeigt, ob die Tabellen angelegt sind und wie viele Meldungen gerade sichtbar sind.
- Die Tabellen werden bei der Installation automatisch angelegt. Die Datei `database/schema.sql` muss nicht mehr von Hand ausgeführt werden.

Geändert und behoben:

- Persönliche Meldungen mit abgelaufenem Datum werden nicht mehr angezeigt (bisher galt das Ablaufdatum nur für öffentliche Meldungen).
- Höchstens 20 Meldungen je Liste, die neuesten zuerst.
- Anzeigename im Shop: „MGD Notification Center“. Die Plugin-ID `MichaThemeV5NotificationCenter` bleibt gleich, damit das Theme die Glocke weiter findet.
- Bei der Deinstallation bleiben die Meldungen in der Datenbank erhalten.

Geprüft: Installation im Demo-Shop jtl.theme.michael-gahn.de mit dem JTL-Installer (Ergebnis OK, Tabellen angelegt, beide Menüpunkte da), Übersicht und Bridge im Demo-Shop, 40 automatische Prüfungen (Bridge mit Test-Datenbank, Updates-Bereich). Nicht geprüft: der Bereich „Updates“ mit echter Admin-Anmeldung, und echte Meldungen in der Glocke.

## 0.1.0 – 23.10.2026

- Erster Entwurf: Tabellen für öffentliche und persönliche Meldungen, Bridge für das Theme.
