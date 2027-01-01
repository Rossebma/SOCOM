# Briefing-Bildschirm

Setze im Eden-Init-Feld eines Objekts mit austauschbarer Textur:

```sqf
[this] call SOCOM_fnc_addBriefing;
```

Öffne am Objekt mit ACE-Interaktion **Briefing** und wähle **Folie 1** oder eine andere Folie. Der Wechsel gilt für alle Spieler. Jeder Bildschirm behält seine eigene Auswahl, auch für später beitretende Spieler. Bis zur ersten Auswahl zeigt das Objekt seine in Eden eingestellte Textur.

Der Aufruf verwendet standardmäßig Texturslot `0`. Bei einem Modell mit einem anderen Slot gib dessen Nummer oder Namen an. Optional verschiebst du den ACE-Interaktionspunkt mit einem dritten Parameter relativ zum Objekt.

```sqf
[this, 1, [0, 0, 0.4]] call SOCOM_fnc_addBriefing;
```

Lege weitere Texturen als `briefing_19.paa`, `briefing_20.paa` usw. in `images\briefing` ab. Nummern von 01 bis 99 werden beim Missionsstart erkannt, Lücken werden übersprungen. Texturkompatible JPG-Dateien werden ebenfalls erkannt. Gibt es beide Formate für dieselbe Nummer, hat PAA Vorrang.

Das Menü benötigt ACE und CBA. Bei einer eigenen RemoteExec-Freigabeliste binde `framework\CfgRemoteExec.hpp` in den vorhandenen `Functions`-Block ein.
