# Nadine – Personal Training Log · 1.0

## Installation auf dem iPhone (GitHub Pages)
1. ZIP am Computer entpacken. Auf https://github.com ein kostenloses Konto erstellen bzw. anmelden.
2. Neues öffentliches Repository erstellen, z. B. `nadine-training`. Keine privaten Trainingsdaten hochladen. Der App-Code enthält nur die vorgegebenen Startwerte; bei öffentlichem Hosting sind auch diese öffentlich sichtbar.
3. Über Add file → Upload files die Dateien index.html, style.css, app.js, sw.js, manifest.webmanifest, icon-192.png und icon-512.png direkt in die oberste Ebene des Repositorys hochladen. Commit changes wählen.
4. Settings → Pages → Build and deployment → Deploy from a branch → main → / (root) → Save. Nach der Bereitstellung den dort angezeigten HTTPS-Link öffnen.
5. Auf Nadines iPhone den Link in Safari öffnen. Teilen → Zum Home-Bildschirm → Hinzufügen (ggf. Als Web-App öffnen aktivieren). App über das neue Symbol öffnen.
6. Unter Daten prüfen, ob der Offline-Cache aktiv ist. Ggf. App einmal online neu öffnen. Flugmodus aktivieren und App erneut öffnen. Testeinheit anlegen, Satz bestätigen, App schließen und erneut öffnen. Testeinheit danach verwerfen.

## Bedienung
- Start: freie Einheit oder Vorlage A/B. Vorlagen haben keine festen Wochentage.
- Training: Übungen auswählen, Reihenfolge ändern, Sätze ergänzen oder entfernen. Die zuletzt bestätigten Satzwerte werden vorgeschlagen. RIR wird neu erfasst, nicht übernommen.
- Pause in Sekunden einstellen; ✓ bestätigt einen Satz und startet den Timer. Nur bestätigte Sätze werden beim Abschluss gespeichert. Timer basiert auf einer Zielzeit; kein garantierter Alarm bei gesperrtem iPhone.
- Übungen: Namen, Muskelgruppen, Geräteeinstellungen, Notizen und Progressionsparameter bearbeiten. Archivieren statt löschen erhält die Historie.
- Verlauf: Vergleich zur letzten dokumentierten Einheit derselben Übung, Bestgewicht und Gewichtsverlauf. Volumenlast ist Gewicht × Wiederholungen, bei Eigengewicht nur Zusatzlast. Kein direkter Hypertrophienachweis.
- Daten: JSON-Backup exportieren, sicher in Dateien/iCloud ablegen und bei Bedarf importieren. Import ersetzt alle Daten. Regelmäßig sichern, besonders vor Gerätewechsel oder Browserbereinigung. Kein Cloud-Sync, keine Verschlüsselung des Exports.

## Entscheidungen und Grenzen
Startwerte aus den zwei Screenshots, keine erfundenen historischen Einheiten. Crunch: 0 kg Zusatzlast. Standardziel 8–12 Wdh., 2,5 kg Steigerung, individuell änderbar. Steigerung wird nur vorgeschlagen, wenn alle zuletzt bestätigten Sätze das obere Ziel erreichen und mindestens 1 RIR dokumentiert wurde. Keine automatische Laständerung. Muskelgruppen sind grobe primäre Zuordnungen.
Die App nutzt lokalen Browserspeicher; iOS kann diesen löschen. Safari und installierte Web-App können getrennte Speicher haben. Deshalb nach Installation direkt in der installierten App trainieren. Kein garantierter Hintergrundalarm, keine geräteübergreifende Synchronisation. Historische Einheiten können gelöscht, aber nicht nachträglich einzeln bearbeitet werden. Vorlagen können aus laufenden Einheiten erstellt, umbenannt und gelöscht werden.

## Tests
JavaScript-Syntax (app.js und sw.js) und automatisierte Logiktests mit Node.js bestanden. `node test.cjs` wiederholt die Logiktests mit simuliertem DOM und Speicher. Browser-End-to-End-Tests wurden durch die Browser-Richtlinie der Entwicklungsumgebung blockiert. Service Worker, Installation, tatsächliche Browserpersistenz, Download/Import-Dialoge und iPhone-Layout müssen deshalb auf einem realen Gerät geprüft werden. Keine Veröffentlichung vorgenommen.
