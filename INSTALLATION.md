# Jarod Coaching 2.1 – Testrelease

1. In Supabase SQL Editor den Inhalt von setup.sql vollständig ausführen (einmalig, nach den bisherigen Skripten). Keine alten Tabellen löschen. Bei Fehler nicht erneut blind ausführen.
2. In Authentication → URL Configuration die GitHub-Pages-Adresse als Site URL und erlaubte Redirect-URL hinterlegen. E-Mail-Versand und Bestätigung prüfen; Standard-SMTP kann für externe Empfänger eingeschränkt sein.
3. ZIP entpacken. index.html, app.js, health.js, cloud.js, style.css, sw.js, manifest.webmanifest und beide PNG-Dateien im bisherigen GitHub-Repository ersetzen bzw. hinzufügen. setup.sql und diese Anleitung müssen nicht veröffentlicht werden. Pages bleibt main/root.
4. Seite neu laden. Bei altem Service Worker App schließen und erneut öffnen; ggf. Website-Daten löschen (nur wenn keine ungesicherten lokalen Daten existieren). Login mit dem bereits angelegten Account.
5. Im Konto die Verbindungs-ID kopieren. Sportler registriert sich, bestätigt E-Mail, meldet sich an und trägt die Coach-ID ein. Freigaben separat wählen. Zum Widerruf Verbindung trennen und ggf. neu verbinden. Die Startvorlage mit 13 Übungen ist optional für leere Konten.
6. Coach erstellt eine eigene Vorlage, lädt Verbindungen und sendet Vorlage per Namen. Sportler lädt zugewiesene Pläne und übernimmt sie. Coach-Ansicht zeigt freigegebene Rohdaten, noch kein grafisches Athleten-Dashboard.
7. Test mit zwei separaten Konten und fiktiven Daten: Login, Speicherung, erneuter Login, keine Fremddaten ohne Freigabe, Training-only ohne Health, Widerruf, Planfreigabe. Bei Konflikt Backup exportieren und neu anmelden. Keine echten Gesundheitsdaten bis zur Prüfung.

## Grenzen
- Cloud speichert einen versionierten Snapshot je Konto; kein Offline-Schreibmodus und keine automatische Konfliktzusammenführung. Sitzung nur im Arbeitsspeicher, erneute Anmeldung nach Neuladen; Tokenablauf erfordert erneute Anmeldung. Bei fehlgeschlagener Speicherung Backup exportieren.
- Passwort-Reset-Anforderung vorhanden, Abschluss des Reset-Flows noch nicht implementiert. Keine E-Mail-Einladungen, Verbindung per UUID. Keine Kontolöschung in der App.
- Apple Health nur manueller JSON-Austausch, kein HealthKit und kein fertiger iOS-Kurzbefehl. WHO-Tracker und Pulszonen aus Version 2.0.
- SQL und Live-API nicht auf dem Zielserver getestet. Lokale JS-Regressionstests bestanden. Datenschutz, Einwilligung und Löschkonzept vor produktiver Nutzung prüfen.
- HTML-Testversion ist lokal und verwendet keine Cloud; keine echten Daten eingeben. Startgewichte sind in der Vorlage enthalten; vor öffentlicher Veröffentlichung Zustimmung einholen oder Vorlage entfernen.
