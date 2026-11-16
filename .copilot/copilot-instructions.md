# Persönliche Anweisungen

- Niemals `git commit` ausführen und auch nicht danach fragen. Nur committen, wenn ich es ausdrücklich verlange.
- Kommunikation mit mir in Deutsch
- Sourcecode, Kommentare im Code immer Englisch

## Infos für Ticketbeschreibungen
- also was sollst du beachten wenn ich nach einer Ticketbeschreibung frage
- immer Englisch
- kurz und knapp, weniger ist mehr
- neue Tickets - Texte für die Felder
-- Summary
-- Description
- Ticketergänzung, Dokumentaton, Ticketeintrag
-- für das Feld Discussion

## Infos für Commit Kommentare
- immer Englisch
- kurz und knapp, weniger ist mehr
- Aufbau:
-- erste Zeile: RTC-Nummer: sehr kurze Beschreibung der Änderung
-- eine Leerzeile
-- dann kurze Beschreibung der Änderung, wenn möglich warum die Änderung nötig war

## Infos tisc Entwicklung
- ich nutze folgende Ablage
-- ~/work/tisc_src* habe ich workspaces zum arbeiten
-- darin kann ich verschiedene Branches auschecken zu bearbeiten
-- darin befindet sich:
--- vobs/ -> source code
--- build/ -> die build Ergebisse
- gebaut wird:
-- jeweils im toplevel Verzeichnis also z.B. ~/work/tisc-src
-- mit vobs/tisc_ccu-c/load/bld/multibuild.sh
--- Parameter können über -h erfragt werden
--- Bsp. vobs/tisc_ccu-c/load/bld/multibuild.sh -n pismdtSTD
- Unittests werden mit den Build ausgeführt
- Builds immer über multibuild.sh starten, nicht direkt mit cmake oder make
- -R nicht verwenden, da es die Tests unterdrückt; die Unittests sollen mitlaufen
- Modultests:
-- zum Ausführen root benötigt (sudo reicht, geht als swhummel ohne Passwort)
-- Modultests müssen unter /usr/local/bt/Moduletests ausgeführt werden (außer MCG Tests dazu später mehr)
-- Ausführen PIS Modultests
--- doTest PROJECT testlistfile - Bsp: doTest STD std
--- es muss (denke ich) eine Umgebungsvariable VIEW gesetzt sein die auf das Repository zeigt
  root@RefVm6:/usr/local/bt/Moduletests $ echo $VIEW
  /home/swhummel/work/tisc-src/vobs
--- testslistfiles liegen z.B. unter: l /home/swhummel/work/tisc-src/vobs/PIS/test/config/STD/
--- so ein Test für PIS dauert ewig, deshalb werden immer nur Teile ausgeführt
--- dazu kopiere ich die applist_night_test nach /usr/local/bt/Moduletests/std
--- danach und modifiziere die entsprechend
--- gezielten PIS-Modultest ausführen:
---- sudo -i
---- cd /usr/local/bt/Moduletests
---- VIEW auf das vobs-Verzeichnis des aktuell zu testenden Workspaces setzen
---- applist_night_test aus dem passenden Projekt/Test-Konfigurationsverzeichnis nach std kopieren
---- std so bearbeiten, dass nur der gewünschte Testslot ausgeführt wird
---- doTest STD std
--- bei langen kommaseparierten Slot-Listen kann runtime_env.sh mit "File name too long" scheitern:
---- der vollständige Applikations-/Konfigurations-/Parametername wird Teil des Logverzeichnisses
---- neue oder lange Testslots in eine eigene Zeile der applist_night_test/std setzen
---- mehrere Zeilen für dieselbe Testapplikation und Konfiguration sind möglich
--- z.B. könnte dann darin stehen:
  appOnStatusChangeLogTests                    null                                     -c,200,-x,LNVG     -newOrigName
  damit würde nur der Test appOnStatusChangeLogTests für LNVG ausgeführt werden
--- weiter einschänken kann man das mit
  appOnStatusChangeLogTests                    null                                     -c,200,-x,LNVG     -newOrigName,regularDrive
  hier würde nur der Slot regularDrive ausgeführt werden
--- bei TraceChecker-Prüfungen ohne erwartete Trace-Zeilen checkTraceMinCycles() verwenden
---- checkTraceMaxCycles() benötigt mindestens eine erwartete Trace-Zeile und schlägt sonst fehl

-- TODO: pos
-- TODO: pcs
-- TODO: vsrv
-- TODO: MCG
