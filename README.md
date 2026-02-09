# Drive Tracker App

Eine Flutter-App zum manuellen Aufzeichnen von Autofahrten mit GPS-Tracking und Statistiken.

## Features

- ✅ Manueller Start/Stopp für Fahrten
- 📍 GPS-basierte Streckenaufzeichnung
- 📊 Live-Anzeige während der Fahrt:
  - Aktuelle Geschwindigkeit
  - Gefahrene Strecke
  - Höchstgeschwindigkeit
  - Durchschnittsgeschwindigkeit
  - Fahrtdauer
- 📝 Liste aller aufgezeichneten Fahrten
- 📈 Detaillierte Statistiken:
  - Gesamtstrecke
  - Anzahl Fahrten
  - Gesamtfahrzeit
  - Strecke im aktuellen Monat
  - Längste Fahrt
  - Höchstgeschwindigkeit (gesamt)
  - Durchschnittliche Streckenlänge
  - CO₂-Einsparung (E-Auto vs. Verbrenner)

## APK erstellen (Online - OHNE lokale Installation)

### Option 1: Codemagic (Empfohlen, Kostenlos)

1. **GitHub Account erstellen** (falls noch nicht vorhanden): https://github.com/signup
2. **Neues Repository erstellen**:
   - Gehe zu https://github.com/new
   - Repository Name: `drive-tracker`
   - Klicke auf "Create repository"
3. **Code hochladen**:
   - Lade alle Dateien aus diesem Projekt in dein GitHub Repository hoch
   - Du kannst das über die Web-Oberfläche machen: "Add file" → "Upload files"
4. **Codemagic Account erstellen**:
   - Gehe zu https://codemagic.io
   - Klicke auf "Sign up for free"
   - Melde dich mit deinem GitHub-Account an
5. **App hinzufügen**:
   - Klicke auf "Add application"
   - Wähle dein `drive-tracker` Repository aus
6. **Build starten**:
   - Wähle "Flutter App" als Projekt-Typ
   - Klicke auf "Start your first build"
   - Nach 5-10 Minuten ist deine APK fertig!
7. **APK herunterladen**:
   - Klicke auf den fertigen Build
   - Lade die APK-Datei herunter
   - Übertrage sie auf dein Android-Handy und installiere sie

### Option 2: GitHub Actions (Alternative)

1. Code auf GitHub hochladen (siehe oben)
2. Die `.github/workflows/build.yml` Datei wird automatisch die APK erstellen
3. Gehe zu "Actions" in deinem Repository
4. Lade die fertige APK unter "Artifacts" herunter

## APK auf Android-Handy installieren

1. APK-Datei auf dein Handy übertragen
2. Datei öffnen
3. "Aus unbekannten Quellen installieren" erlauben (in den Einstellungen)
4. App installieren
5. Fertig!

## Lokale Installation (Falls du Flutter installiert hast)

```bash
# Dependencies installieren
flutter pub get

# App auf angeschlossenem Gerät starten
flutter run

# APK erstellen
flutter build apk --release
```

Die fertige APK findest du dann unter: `build/app/outputs/flutter-apk/app-release.apk`

## Berechtigungen

Die App benötigt folgende Berechtigungen:
- **GPS/Standort**: Für die Streckenaufzeichnung
- **Hintergrund-Standort**: Um auch bei gesperrtem Display zu tracken

## Technische Details

- **Framework**: Flutter
- **Datenbank**: SQLite (lokal auf dem Gerät)
- **GPS**: Geolocator Package
- **Min. Android Version**: Android 5.0 (API 21)

## Support

Bei Problemen oder Fragen kannst du ein Issue auf GitHub erstellen.

## Lizenz

MIT License - Frei verwendbar
