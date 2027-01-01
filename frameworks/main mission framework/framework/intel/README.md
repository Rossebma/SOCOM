# Intel im SOCOM-Missionsframework

1. Übernimm die Hauptvorlage in die Mission. ACE3 mit Intel Items und CBA_A3 müssen auf Server und Clients geladen sein.
2. Platziere in Eden ein normales, vernetztes Requisit. Deaktiviere **Einfaches Objekt**. Trage für den Laptop im Init-Feld Folgendes ein.

```sqf
[this, "INT_06"] call SOCOM_fnc_addIntel;
```

Bei großen Objekten lässt sich der ACE-Interaktionspunkt im Modell verschieben, hier 80 cm nach oben.

```sqf
[this, "INT_06", [0, 0, 0.8]] call SOCOM_fnc_addIntel;
```

Die Vorlage lädt `config/intel.sqf` vor den Eden-Objekt-Inits. Dort stehen die 20 Einträge für Mission 1. Mit `SOCOM_intelEnabled = false;` in `config/framework.sqf` lässt sich das Modul abschalten.

Bei einer eigenen RemoteExec-Freigabeliste binde `framework\CfgRemoteExec.hpp` in den vorhandenen Block `CfgRemoteExec >> Functions` ein. Das Framework-Fragment enthält bereits die Serverfreigabe für `SOCOM_fnc_collectIntel`. Entferne beim Wechsel die eigenständigen Intel-Includes und eine eventuell bereits separat eingetragene Freigabe für diese Funktion.

## Zuordnung

| ID | Gegenstand | Vorschlag für Eden |
|---|---|---|
| INT_01 | Kassenbuch | Land_Notepad_F |
| INT_02 | Satellitenaufnahme | Land_FilePhotos_F |
| INT_03 | Mobiltelefon | Land_MobilePhone_smart_F |
| INT_04 | Terminzettel | Land_Notepad_F |
| INT_05 | Inventarliste | Land_File1_F |
| INT_06 | Laptop | Land_Laptop_unfolded_F |
| INT_07 | Reparaturantrag | Land_File2_F |
| INT_08 | Wachbuch | Land_Notepad_F |
| INT_09 | Geschäftsbericht | Land_File1_F |
| INT_10 | Brief an den Bruder | Land_File2_F |
| INT_11 | Quittung | Land_File1_F |
| INT_12 | Tagebuch | Land_Notepad_F |
| INT_13 | Vereinbarung | Land_File1_F |
| INT_14 | Informantenbericht | Land_File2_F |
| INT_15 | Geldgeber | Land_File1_F |
| INT_16 | Straßenkarte | Land_Map_F |
| INT_17 | Fotos | Land_Photos_V3_F |
| INT_18 | Vermisstenliste | Land_File2_F |
| INT_19 | Geschäftsunterlagen | Land_File1_F |
| INT_20 | Familienbrief | Land_File2_F |

## Eigene Inhalte

Ergänze in `config/intel.sqf` weitere Zeilen im äußeren Array. Trenne Einträge durch Kommas. Das letzte Element bekommt kein abschließendes Komma. Verwende eindeutige IDs. Beispiel für ein Dokument mit zwei Zeilen.

```sqf
["INT_21", "Brief lesen", "Brief von Farid", ["Karim,", "Ruf mich bitte an."]]
```

Das optionale fünfte Feld wählt den ACE-Gegenstand. Standard ist acex_intelitems_document. acex_intelitems_notepad ist beschreibbar. Für Fotos übergib pro Aufnahme einen vorhandenen Bildpfad im Inhaltsarray und acex_intelitems_photo als fünftes Feld. Optional lassen sich die Titel mit `|` trennen. Bei einem gemeinsamen Titel nummeriert das Framework die Fotos. Beispiel für später, sobald die Datei existiert.

```sqf
["INT_02", "Aufnahme prüfen", "Luftbild", ["images\safran.jpg"], "acex_intelitems_photo"]
```

Für einen ACE-Fortschrittsbalken hänge die Suchdauer als Zahl in Sekunden an. Bei Standarddokumenten kann die Zahl direkt ins fünfte Feld. Nach einem expliziten ACE-Gegenstandstyp steht sie im sechsten Feld. Weitere Beispiele stehen auskommentiert in `config/intel.sqf`.

INT_02 und INT_16 sind derzeit Textdokumente. INT_17 vergibt nach fünf Sekunden zwei Fotos. Die Kartenreferenz in INT_04 ist als abgerissen beschrieben. Die zusätzlichen Markierungen in INT_16 sind erzählerische Vorschläge.

## Fotogröße auf der Karte

In `config/framework.sqf` legt `SOCOM_intelPhotoScale` die Größe des ACE-Fotofensters fest. `2.0` verdoppelt Breite und Höhe, soweit es der Bildschirm zulässt. Mit `1.0` gilt die ACE-Originalgröße. Das Seitenverhältnis bleibt erhalten. Der Faktor gilt für ACE-Intel-Fotos in der Mission.

## Verhalten und Test auf dem Dedicated Server

- Der Finder erhält ein ACE-Intelitem und öffnet es über die ACE-Selbstinteraktion. Es gibt keinen automatischen Briefingeintrag für die Gruppe.
- Bei der Registrierung entfernt das Modul vorhandene Skriptaktionen, sperrt den Inventarzugriff am Objekt und blendet seine ACE-Klassenaktionen aus. Verwende Requisiten ohne fest eingebaute Arma-Aktionen wie Türen oder Fahrzeuge.
- Nach erfolgreicher Übergabe aller zugehörigen Gegenstände löscht der Server das Objekt für alle Spieler. Mehrere Objekte mit derselben ID bleiben separate Funde.
- Teste mit zwei Spielern zuerst den Laptop. Beide sollen am Laptop nur die Intel-Aktion sehen. Prüfe mit einem zweiten Laptop ohne Intel-ID, ob dessen ursprüngliche Aktionen weiter angezeigt werden. Bei gleichzeitiger Benutzung darf nur ein Spieler das Dokument erhalten.
- Prüfe bei einem später beitretenden Spieler, dass der eingesammelte Laptop verschwunden ist.
- Teste eine Suchdauer von vier Sekunden. Brich einmal mit Esc ab und suche anschließend erneut. Erst nach Ablauf soll der Fund ins Inventar gelangen.
- Teste ein weiteres Objekt mit vollem Inventar. Nach dem Freimachen von Platz muss es weiter durchsuchbar sein.
- Bei fehlender Aktion prüfe ID, Objektposition und RPT auf [SOCOM Intel]. Bei ausbleibender Antwort prüfe die RemoteExec-Freigabe.
