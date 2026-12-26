# Guster-Rad – Ein Dorf am Abgrund

[English below](#english)

Hier liegen die Spieldateien von **Guster-Rad**, einem Open-World-Spiel in Gusterath an der Ruwer, in den Dörfern ringsum und in Trier. Das Gelände, die Häuser und die Straßen stammen aus amtlichen offenen Geodaten.

**Beta: Das Spiel ist in Arbeit.** Es kann stehen bleiben oder abstürzen; was seit dem letzten Speichern geschah, ist dann verloren. Eure Spielstände bleiben, wenn ihr eine neue Fassung einspielt. Benutzung auf eigene Verantwortung.

Jede Fassung steht unter [Releases](../../releases). **Ihr braucht zwei Dateien:** das Spiel für euer System und die Kartendaten, `GusterRad-v…-daten.pck`. Die Kartendaten sind für alle Systeme gleich. Bei jeder Fassung steht, welche Kartendaten zu ihr gehören; ändern sie sich nicht, behaltet ihr die Datei.

| System | Datei | Voraussetzung |
| --- | --- | --- |
| Windows | `GusterRad-v…-windows-x86_64.zip` | Windows 10 oder 11, 64 Bit, Grafikkarte mit Vulkan 1.2 |
| macOS | `GusterRad-v…-macos-universal.zip` | macOS 13 oder neuer, am besten ein Mac mit Apple-Chip (M1 oder neuer) |
| Linux | `GusterRad-v…-linux-x86_64.AppImage` oder `.tar.gz` | 64 Bit, Grafikkarte mit Vulkan 1.2 |
| alle | `GusterRad-v…-daten.pck` | gehört zu jedem System dazu |

Der Rechner braucht 16 GB Arbeitsspeicher, 32 GB sind besser. Das Spiel allein belegt etwa 12 bis 15 GB, mit 16 GB ist es also knapp. Gemessen ist das unter Linux. Auf einem Mac hat das Spiel einen automatischen Probelauf ohne Bild bestanden; mit Bild haben wir es dort noch nicht gespielt. Auf einem echten Windows-Rechner haben wir es noch nicht gestartet. Was sonst gemessen und was als Mangel bekannt ist, steht beim Release.

Das Spiel ist nicht mit einem Zertifikat von Microsoft oder Apple signiert. Beide Systeme warnen deshalb vor dem ersten Start.

### Windows

1. Die Zip-Datei mit „Alle extrahieren“ in einen Ordner entpacken. Aus der Zip-Datei heraus startet das Spiel nicht.
2. `GusterRad-v…-daten.pck` in den Ordner `GusterRad` legen, neben `GusterRad.exe`. `GusterRad.pck` bleibt dort ebenfalls liegen.
3. `GusterRad.exe` starten.
4. Zeigt Windows „Der Computer wurde durch Windows geschützt“: „Weitere Informationen“, dann „Trotzdem ausführen“.

### macOS

1. Die Zip-Datei öffnen und `Guster-Rad.app` in den Ordner „Programme“ ziehen.
2. `GusterRad-v…-daten.pck` im Ordner „Downloads“ lassen oder neben die App legen.
3. Die App starten. macOS meldet, dass es sie nicht überprüfen kann. Das Fenster schließen.
4. Systemeinstellungen → „Datenschutz & Sicherheit“ → ganz unten bei Guster-Rad „Dennoch öffnen“. Das ist nur beim ersten Mal nötig.
5. Fragt macOS, ob Guster-Rad auf den Ordner „Downloads“ zugreifen darf: „Erlauben“. Das Spiel sucht dort nur die Kartendaten. Wer das nicht möchte, legt die Datei in den Ordner `Library/Application Support/Guster-Rad` im eigenen Benutzerordner; das Spiel öffnet ihn auf Wunsch, wenn die Kartendaten fehlen.

Wer [Homebrew](https://brew.sh) nutzt, installiert beide Dateien mit einem Befehl:

```sh
brew install --cask ckesselh/tap/guster-rad-daten ckesselh/tap/guster-rad
```

Neue Fassungen holt `brew upgrade`. Damit die App ohne Freigabe in den Systemeinstellungen startet, entfernt Homebrew bei ihr die Quarantäne-Markierung von macOS; das ist nicht der von Homebrew empfohlene Weg. Mehr dazu, auch zum Entfernen: [ckesselh/homebrew-tap](https://github.com/ckesselh/homebrew-tap).

### Linux

`GusterRad-v…-daten.pck` in denselben Ordner legen wie das AppImage. Dann das AppImage ausführbar machen und starten.

```sh
chmod +x GusterRad-v*-linux-x86_64.AppImage
./GusterRad-v*-linux-x86_64.AppImage
```

Startet das AppImage nicht, weil FUSE fehlt, nehmt das Archiv: entpacken, `GusterRad-v…-daten.pck` in den Ordner `GusterRad` legen, dann `GusterRad/GusterRad.x86_64` starten.

### Wenn der Rechner heiß oder laut wird

In den Einstellungen unter „Leistung“ die Stufe „Sparsam“ wählen. Das Spiel begrenzt seine Bilder je Sekunde immer; auf Laptops und Macs sind es höchstens 60.

### Prüfsummen

`SHA256SUMS.txt` liegt bei jeder Fassung. Unter Linux: `sha256sum -c SHA256SUMS.txt --ignore-missing`

### Rechte

Guster-Rad ist kostenlos, aber nicht quelloffen. Die Arbeit anderer, die darin steckt, und ihre Lizenzen stehen in [THIRD_PARTY_LICENSES.txt](THIRD_PARTY_LICENSES.txt); `LIZENZEN.txt` liegt auch neben dem Spiel.

©GeoBasis-DE / LVermGeoRP 2026, dl-de/by-2-0, www.lvermgeo.rlp.de [Daten bearbeitet] · © OpenStreetMap-Mitwirkende, ODbL

`GusterRad-v…-osm-daten.tar.gz` braucht ihr zum Spielen nicht. Darin liegen die Listen, die wir aus OpenStreetMap abgeleitet haben (Straßen, Haltestellen, Gleise, Stellplätze), zur Weiterverwendung unter der ODbL.

---

## English

These are the game files of **Guster-Rad**, an open-world game set in Gusterath in the Ruwer valley, the villages around it and the city of Trier in Germany. Terrain, houses and roads come from official open geodata. The game is in German.

**Beta: the game is work in progress.** It may freeze or crash, and what happened since it was last saved is lost then. Your saved games stay when you install a new version. Use it at your own risk.

Every version is under [Releases](../../releases). **You need two files:** the game for your system and the map data, `GusterRad-v…-daten.pck`. The map data are the same for all systems. Every version says which map data belong to it; when they have not changed, you keep the file.

| System | File | Needs |
| --- | --- | --- |
| Windows | `GusterRad-v…-windows-x86_64.zip` | Windows 10 or 11, 64 bit, a graphics card with Vulkan 1.2 |
| macOS | `GusterRad-v…-macos-universal.zip` | macOS 13 or newer, preferably a Mac with an Apple chip (M1 or newer) |
| Linux | `GusterRad-v…-linux-x86_64.AppImage` or `.tar.gz` | 64 bit, a graphics card with Vulkan 1.2 |
| all | `GusterRad-v…-daten.pck` | goes with every system |

The computer needs 16 GB of memory, 32 GB are better. The game alone takes about 12 to 15 GB, so 16 GB are tight. We measured this on Linux. On a Mac the game has passed an automatic run without a picture; we have not played it there with a picture yet. We have not started it on a real Windows computer yet. What else was measured, and the known faults, are in the text of the release (in German).

The game is not signed with a certificate from Microsoft or Apple, so both systems warn before the first start.

### Windows

1. Unpack the zip file into a folder with "Extract All". The game does not start from inside the zip file.
2. Put `GusterRad-v…-daten.pck` into the folder `GusterRad`, beside `GusterRad.exe`. `GusterRad.pck` stays there too.
3. Start `GusterRad.exe`.
4. If Windows says "Windows protected your PC": "More info", then "Run anyway".

### macOS

1. Open the zip file and move `Guster-Rad.app` to the Applications folder.
2. Leave `GusterRad-v…-daten.pck` in the Downloads folder or put it beside the app.
3. Start the app. macOS says that it cannot verify it. Close that window.
4. System Settings → "Privacy & Security" → at the bottom, next to Guster-Rad, "Open Anyway". This is needed only the first time.
5. If macOS asks whether Guster-Rad may access the Downloads folder: "Allow". The game only looks for the map data there. If you would rather not, put the file into the folder `Library/Application Support/Guster-Rad` in your home folder; the game offers to open it when the map data are missing.

If you use [Homebrew](https://brew.sh), one command installs both files:

```sh
brew install --cask ckesselh/tap/guster-rad-daten ckesselh/tap/guster-rad
```

`brew upgrade` brings new versions. So that the app starts without approval in System Settings, Homebrew removes the macOS quarantine mark from it; this is not the way Homebrew recommends. More about it, also how to uninstall (in German): [ckesselh/homebrew-tap](https://github.com/ckesselh/homebrew-tap).

### Linux

Put `GusterRad-v…-daten.pck` into the same folder as the AppImage. Then make the AppImage executable and start it.

```sh
chmod +x GusterRad-v*-linux-x86_64.AppImage
./GusterRad-v*-linux-x86_64.AppImage
```

If the AppImage does not start because FUSE is missing, take the archive: unpack it, put `GusterRad-v…-daten.pck` into the folder `GusterRad`, then start `GusterRad/GusterRad.x86_64`.

### If the computer gets hot or loud

In the settings ("Einstellungen") choose "Sparsam" under "Leistung". The game always limits its pictures per second; on laptops and Macs to 60 at most.

### Checksums

`SHA256SUMS.txt` comes with every version. On Linux: `sha256sum -c SHA256SUMS.txt --ignore-missing`

### Rights

Guster-Rad is free of charge but not open source. The work of others in it and the licences are in [THIRD_PARTY_LICENSES.txt](THIRD_PARTY_LICENSES.txt); `LIZENZEN.txt` also comes beside the game.

You do not need `GusterRad-v…-osm-daten.tar.gz` to play. It holds the lists we derived from OpenStreetMap (streets, stops, tracks, parking spaces), for others to use under the ODbL.
