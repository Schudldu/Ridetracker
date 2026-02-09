# 🚀 SCHRITT-FÜR-SCHRITT: APK ERSTELLEN (FÜR IPAD + ANDROID HANDY)

## Du brauchst:
- ✅ iPad (für GitHub Upload)
- ✅ Android Handy (zum Installieren)
- ✅ Internetverbindung

---

## METHODE 1: Codemagic (EMPFOHLEN - 100% KOSTENLOS)

### Schritt 1: GitHub Account erstellen
1. Gehe auf dem iPad zu: **https://github.com/signup**
2. Erstelle einen kostenlosen Account
3. Bestätige deine E-Mail

### Schritt 2: Neues Repository erstellen
1. Gehe zu: **https://github.com/new**
2. Repository Name: `drive-tracker`
3. Setze auf **Public** (wichtig für kostenlosen Build)
4. Klicke auf **"Create repository"**

### Schritt 3: Code hochladen
1. In deinem neuen Repository: Klicke auf **"uploading an existing file"**
2. Lade ALLE Dateien aus diesem Projekt-Ordner hoch:
   - Ziehe alle Dateien und Ordner in den Upload-Bereich
   - Wichtig: Die gesamte Ordnerstruktur muss erhalten bleiben
3. Klicke auf **"Commit changes"**

**TIPP**: Du kannst auch die ZIP-Datei des gesamten Projekts hochladen und auf GitHub entpacken.

### Schritt 4: Codemagic Account erstellen
1. Gehe zu: **https://codemagic.io**
2. Klicke auf **"Sign up for free"**
3. Wähle **"Sign up with GitHub"**
4. Autorisiere Codemagic (erlaubt Zugriff auf deine Repositories)

### Schritt 5: App in Codemagic hinzufügen
1. Nach dem Login: Klicke auf **"Add application"**
2. Wähle dein Repository **"drive-tracker"** aus
3. Wähle **"Flutter App"** als Projekt-Typ
4. Klicke auf **"Finish: Add application"**

### Schritt 6: Build-Konfiguration
1. In den App-Einstellungen:
   - Build mode: **Release**
   - Platform: **Android**
2. Scrolle nach unten und klicke auf **"Start new build"**

### Schritt 7: Warten und APK herunterladen
1. Der Build dauert ca. **5-10 Minuten**
2. Du siehst den Fortschritt live
3. Bei "✅ Build successful":
   - Klicke auf den Build
   - Scrolle zu **"Artifacts"**
   - Klicke auf **"app-release.apk"** zum Download

### Schritt 8: APK auf Handy installieren
1. Übertrage die APK-Datei auf dein Android-Handy:
   - Per E-Mail an dich selbst senden
   - Oder über Cloud (Google Drive, Dropbox)
   - Oder per Kabel (wenn möglich)
2. Öffne die APK-Datei auf dem Handy
3. Android wird warnen - erlauben:
   - Einstellungen → Sicherheit
   - "Unbekannte Apps installieren" aktivieren
4. Installiere die App
5. **FERTIG!** 🎉

---

## METHODE 2: GitHub Actions (Alternative)

Diese Methode erstellt die APK automatisch bei jedem Upload:

### Schritte:
1. Folge Schritt 1-3 von Methode 1 (GitHub Account + Repository + Upload)
2. Die APK wird **automatisch** erstellt durch die `.github/workflows/build.yml` Datei
3. Nach ca. 5-10 Minuten:
   - Gehe zu deinem Repository
   - Klicke auf **"Actions"** (oben)
   - Klicke auf den neuesten Workflow-Run
   - Scrolle zu **"Artifacts"**
   - Lade **"drive-tracker-apk"** herunter
4. Installiere wie in Methode 1, Schritt 8

---

## HÄUFIGE PROBLEME & LÖSUNGEN

### Problem: "Build failed" in Codemagic
**Lösung**: 
- Überprüfe, ob ALLE Dateien hochgeladen wurden
- Besonders wichtig: `pubspec.yaml`, alle `.dart` Dateien, `android/` Ordner

### Problem: "App lässt sich nicht installieren"
**Lösung**:
- Gehe zu Einstellungen → Sicherheit
- Aktiviere "Unbekannte Quellen" bzw. "Aus dieser Quelle installieren"

### Problem: "GPS funktioniert nicht"
**Lösung**:
- Nach dem ersten Start: GPS-Berechtigung gewähren
- In Android-Einstellungen → Apps → Drive Tracker → Berechtigungen
- Standort auf "Immer zulassen" setzen

---

## WAS DIE APP KANN

✅ **Tracking-Screen**: Großer grüner Start-Button, roter Stop-Button
✅ **Live-Anzeige**: Geschwindigkeit, Strecke, Max-Speed, Ø-Speed während der Fahrt
✅ **Fahrten-Liste**: Alle aufgezeichneten Fahrten mit Details
✅ **Statistiken**: Gesamtübersicht, Monatsstatistik, Rekorde, CO₂-Einsparung

---

## KOSTEN

**KOMPLETT KOSTENLOS:**
- GitHub: Kostenlos ✅
- Codemagic: 500 Build-Minuten/Monat kostenlos ✅
- GitHub Actions: 2000 Build-Minuten/Monat kostenlos ✅

---

## DAUER

Von jetzt bis zur fertigen installierten App: **20-30 Minuten**
(davon 10 Minuten Warten auf den Build)

---

## SUPPORT

Bei Fragen:
1. Schaue in die `README.md` Datei
2. Erstelle ein Issue auf GitHub
3. Überprüfe die Build-Logs in Codemagic

**VIEL ERFOLG! 🚗💨**
