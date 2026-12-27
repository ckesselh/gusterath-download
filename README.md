# Guster-Rad – Ein Dorf am Abgrund

[English below](#english)

Hier liegen die Spieldateien von **Guster-Rad**, einem Open-World-Spiel in Gusterath an der Ruwer, in den Dörfern ringsum und in Trier. Das Gelände, die Häuser und die Straßen stammen aus amtlichen offenen Geodaten.

Menüs, Untertitel und Hinweise könnt ihr auf Deutsch oder Englisch lesen. Die Stimmen sind auf Deutsch.

**Beta: Das Spiel ist in Arbeit.** Es kann stehen bleiben oder abstürzen; was seit dem letzten Speichern geschah, ist dann verloren. Eure Spielstände bleiben, wenn ihr eine neue Version einspielt. Benutzung auf eigene Verantwortung.

Jede Version steht unter [Releases](../../releases). **Ihr ladet nur das Spiel für euer System.** Die Kartendaten, `GusterRad-v…-daten.pck`, holt es beim ersten Start selbst. Ihr könnt sie auch selbst laden, etwa für einen Rechner ohne Internet, und neben das Spiel legen; sie sind für alle Systeme gleich. Versionen bis 0.1.1 holen sie nicht selbst, dort legt ihr die Datei von Hand dazu.

| System | Datei | Voraussetzung |
| --- | --- | --- |
| Windows | `GusterRad-v…-windows-x86_64-setup.exe` oder `.zip` | Windows 10 oder 11, 64 Bit, Grafikkarte mit Vulkan 1.2 |
| macOS | `GusterRad-v…-macos-universal.zip` | macOS 13 oder neuer, am besten ein Mac mit Apple-Chip (M1 oder neuer) |
| Linux | `GusterRad-v…-linux-x86_64.AppImage` oder `.tar.gz` | 64 Bit, Grafikkarte mit Vulkan 1.2 |
| alle | `GusterRad-v…-daten.pck` | holt das Spiel selbst |

Ihr braucht 16 GB Arbeitsspeicher, 32 GB sind besser. Mit 32 GB belegt das Spiel 12 bis 15 GB. Mit 16 GB stellt es sich von selbst sparsamer ein und belegt weniger. Wie viel es genau ist, haben wir auf einem Mac noch nicht gemessen, und selbst gespielt haben wir es dort auch noch nicht. Daneben solltet ihr möglichst wenig anderes laufen lassen.

Auf einem Mac hat das Spiel bisher nur einen automatischen Probelauf ohne Bild bestanden. Mit Bild hat es dort noch niemand von uns gespielt. Wenn ihr helfen mögt, beendet das Spiel und öffnet das Programm „Terminal“. Gebt `open -a Guster-Rad --args --probe` ein und startet wie immer ein Spiel. Es misst etwa sieben Minuten und zeigt danach, wo die Datei mit dem Ergebnis liegt. Die Datei könnt ihr uns schicken.

Auf einem echten Windows-Rechner haben wir es noch nicht gestartet. Was sonst gemessen und was als Mangel bekannt ist, steht beim Release.

Das Spiel ist nicht mit einem Zertifikat von Microsoft oder Apple signiert. Beide Systeme warnen deshalb vor dem ersten Start.

### Windows

**Unter Windows geht es am einfachsten mit dem Installationsprogramm `…-windows-x86_64-setup.exe`.** Es ist klein, lädt das Spiel und die Kartendaten selbst und braucht keine Administratorrechte. Das Installationsprogramm einer neuen Version lädt nur, was sich geändert hat.

Ohne Installation geht es so.

1. Die Zip-Datei mit „Alle extrahieren“ in einen Ordner entpacken. Aus der Zip-Datei heraus startet das Spiel nicht.
2. Im Ordner `GusterRad` das Programm `GusterRad.exe` starten.
3. Zeigt Windows „Der Computer wurde durch Windows geschützt“: „Weitere Informationen“, dann „Trotzdem ausführen“.

### macOS

1. Die Zip-Datei öffnen und `Guster-Rad.app` in den Ordner „Programme“ ziehen.
2. Die App starten. macOS meldet, dass es sie nicht überprüfen kann. Das Fenster schließen.
3. Systemeinstellungen → „Datenschutz & Sicherheit“ → ganz unten bei Guster-Rad „Dennoch öffnen“. Das ist nur beim ersten Mal nötig.
4. Fragt macOS, ob Guster-Rad auf den Ordner „Downloads“ zugreifen darf: Das Spiel sucht dort nur, ob ihr die Kartendaten schon geladen habt. Wer das nicht möchte, lehnt ab; das Spiel holt sie dann selbst.

Wer [Homebrew](https://brew.sh) nutzt, installiert Spiel und Kartendaten mit einem Befehl:

```sh
brew install --cask ckesselh/tap/guster-rad-daten ckesselh/tap/guster-rad
```

Neue Versionen holt `brew upgrade`. Damit die App ohne Freigabe in den Systemeinstellungen startet, entfernt Homebrew bei ihr die Quarantäne-Markierung von macOS; das ist nicht der von Homebrew empfohlene Weg. Mehr dazu, auch zum Entfernen: [ckesselh/homebrew-tap](https://github.com/ckesselh/homebrew-tap).

### Linux

Das AppImage ausführbar machen und starten.

```sh
chmod +x GusterRad-v*-linux-x86_64.AppImage
./GusterRad-v*-linux-x86_64.AppImage
```

Startet das AppImage nicht, weil FUSE fehlt, nehmt das Archiv: entpacken, dann `GusterRad/GusterRad.x86_64` starten.

### Wenn der Rechner heiß oder laut wird

In den Einstellungen unter „Leistung“ die Stufe „Sparsam“ wählen. Das Spiel begrenzt seine Bilder je Sekunde immer; auf Laptops und Macs sind es höchstens 60.

### Prüfsummen

`SHA256SUMS.txt` liegt bei jeder Version. Unter Linux: `sha256sum -c SHA256SUMS.txt --ignore-missing`

### Rechte

Guster-Rad ist kostenlos, aber nicht quelloffen. Die Arbeit anderer, die darin steckt, und ihre Lizenzen stehen in [THIRD_PARTY_LICENSES.txt](THIRD_PARTY_LICENSES.txt); `LIZENZEN.txt` liegt auch neben dem Spiel.

©GeoBasis-DE / LVermGeoRP 2026, dl-de/by-2-0, www.lvermgeo.rlp.de [Daten bearbeitet] · © OpenStreetMap-Mitwirkende, ODbL

`GusterRad-v…-osm-daten.tar.gz` braucht ihr zum Spielen nicht. Darin liegen die Listen, die wir aus OpenStreetMap abgeleitet haben (Straßen, Haltestellen, Gleise, Stellplätze), zur Weiterverwendung unter der ODbL.

---

## English

These are the game files of **Guster-Rad**, an open-world game set in Gusterath in the Ruwer valley, the villages around it and the city of Trier in Germany. Terrain, houses and roads come from official open geodata. Menus, subtitles and hints are available in German and English. The voices are in German.

**Beta: the game is work in progress.** It may freeze or crash, and what happened since it was last saved is lost then. Your saved games stay when you install a new version. Use it at your own risk.

Every version is under [Releases](../../releases). **You only download the game for your system.** It fetches the map data, `GusterRad-v…-daten.pck`, by itself at the first start. You can also download them yourself, for example for a computer without internet, and put them beside the game; they are the same for all systems. Versions up to 0.1.1 do not fetch them, there you add the file by hand.

| System | File | Needs |
| --- | --- | --- |
| Windows | `GusterRad-v…-windows-x86_64-setup.exe` or `.zip` | Windows 10 or 11, 64 bit, a graphics card with Vulkan 1.2 |
| macOS | `GusterRad-v…-macos-universal.zip` | macOS 13 or newer, preferably a Mac with an Apple chip (M1 or newer) |
| Linux | `GusterRad-v…-linux-x86_64.AppImage` or `.tar.gz` | 64 bit, a graphics card with Vulkan 1.2 |
| all | `GusterRad-v…-daten.pck` | the game fetches it |

The game requires 16 GB of memory, though 32 GB is better. With 32 GB, it uses 12 to 15 GB. With 16 GB, it automatically adjusts to be more economical and uses less. We have not yet measured the exact amount on a Mac, and we have not played it there ourselves yet. As little else as possible should be running alongside it.

On a Mac the game has passed an automatic run without a picture; we have not played it there with a picture yet. If you would like to help, quit the game, enter `open -a Guster-Rad --args --probe` in Terminal, and then start a game as usual. It takes you to five places over about seven minutes and then shows where to find the file containing memory use and frames per second. Nothing is sent. If you send us the file, it will help us a lot.

We have not started it on a real Windows computer yet. What else was measured, and the known faults, are in the text of the release (in German).

The game is not signed with a certificate from Microsoft or Apple, so both systems warn before the first start.

### Windows

**On Windows the installer `…-windows-x86_64-setup.exe` is the easiest way.** It is small, downloads the game and the map data itself and needs no administrator rights. The installer of a newer version only downloads what has changed.

To play without installing, follow these steps.

1. Unpack the zip file into a folder with "Extract All". The game does not start from inside the zip file.
2. Start `GusterRad.exe` in the folder `GusterRad`.
3. If Windows says "Windows protected your PC": "More info", then "Run anyway".

### macOS

1. Open the zip file and move `Guster-Rad.app` to the Applications folder.
2. Start the app. macOS says that it cannot verify it. Close that window.
3. System Settings → "Privacy & Security" → at the bottom, next to Guster-Rad, "Open Anyway". This is needed only the first time.
4. If macOS asks whether Guster-Rad may access the Downloads folder: the game only looks whether you have downloaded the map data already. If you would rather not, decline; the game then fetches them itself.

If you use [Homebrew](https://brew.sh), one command installs the game and the map data:

```sh
brew install --cask ckesselh/tap/guster-rad-daten ckesselh/tap/guster-rad
```

`brew upgrade` brings new versions. So that the app starts without approval in System Settings, Homebrew removes the macOS quarantine mark from it; this is not the way Homebrew recommends. More about it, also how to uninstall (in German): [ckesselh/homebrew-tap](https://github.com/ckesselh/homebrew-tap).

### Linux

Make the AppImage executable and start it.

```sh
chmod +x GusterRad-v*-linux-x86_64.AppImage
./GusterRad-v*-linux-x86_64.AppImage
```

If the AppImage does not start because FUSE is missing, take the archive: unpack it, then start `GusterRad/GusterRad.x86_64`.

### If the computer gets hot or loud

In the settings ("Einstellungen") choose "Sparsam" under "Leistung". The game always limits its pictures per second; on laptops and Macs to 60 at most.

### Checksums

`SHA256SUMS.txt` comes with every version. On Linux: `sha256sum -c SHA256SUMS.txt --ignore-missing`

### Rights

Guster-Rad is free of charge but not open source. The work of others in it and the licences are in [THIRD_PARTY_LICENSES.txt](THIRD_PARTY_LICENSES.txt); `LIZENZEN.txt` also comes beside the game.

You do not need `GusterRad-v…-osm-daten.tar.gz` to play. It holds the lists we derived from OpenStreetMap (streets, stops, tracks, parking spaces), for others to use under the ODbL.
