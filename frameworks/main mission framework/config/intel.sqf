/*
    SOCOM Intel – Konfiguration für Missionsbauer

    Jeder Eintrag ist ein Array. Die ersten vier Felder sind Pflicht.
    1. ID          Eindeutige Kennung in Anführungszeichen. Groß- und Kleinschreibung
                   wird beim Zuordnen ignoriert. In Eden dieselbe ID verwenden.
    2. Aktion      Beschriftung der ACE-Aktion am Objekt und des Fortschrittsbalkens.
    3. Titel       Name des Fundes in der ACE-Intel-Auswahl. Bei mehreren Fotos
                   einen gemeinsamen Titel oder je Foto einen mit | getrennten
                   Titel in derselben Reihenfolge angeben. Ein gemeinsamer
                   Titel wird automatisch nummeriert.
    4. Inhalt      Array aus Strings. Bei Dokumenten ist jeder String eine Textzeile.
                   Bei Fotos wird jeder Bildpfad ein eigener ACE-Gegenstand.
                   Die Pfade sind relativ zur mission.sqm.
    5. Typ/Dauer   Optional. String für einen ACE-Intel-Gegenstand oder Zahl
                   für die Suchdauer eines Standarddokuments.
    6. Dauer       Optional nach einem Gegenstandstyp. Zahl in Sekunden, z. B. 4
                   oder 2.5. Ohne Dauer oder bei 0 erfolgt die Aufnahme direkt.

    ACE-Gegenstandstypen
    - acex_intelitems_document   Schreibgeschütztes Dokument, Standard
    - acex_intelitems_notepad    Beschreibbarer Notizblock
    - acex_intelitems_photo      Ein ACE-Foto pro Bildpfad im vierten Feld

    Verwendung
    1. Ein Beispiel in das äußere Array übernehmen oder eine bestehende Zeile
       ändern. Einträge mit Kommas trennen. Hinter dem letzten Eintrag im
       Array steht kein Komma.
    2. Für Fotos die Datei mit der Mission ablegen, z. B. unter images\intel.
       Der relative Pfad verwendet einfache Backslashes.
    3. Im Init-Feld eines vernetzten Eden-Requisits die ID zuweisen.
       [this, "INT_BSP_FOTO"] call SOCOM_fnc_addIntel;
       Optional setzt [0, 0, 0.8] als drittes Argument die Aktion 80 cm höher.
    4. Mission neu starten bzw. nach Änderungen erneut als PBO exportieren.

    Mit Suchdauer startet ACE den Fortschrittsbalken. Abbrechen mit Esc lässt
    den Fund verfügbar. Nach Abschluss prüft der Server die Aufnahme. Bei
    zu wenig Platz für alle noch offenen Gegenstände bleibt der Fund verfügbar.

    Beispiele zum Kopieren

    Standarddokument, sofort
    ["INT_BSP_BRIEF", "Brief lesen", "Brief von Farid", ["Karim,", "Ruf mich an."]]

    Standarddokument, 4 Sekunden
    ["INT_BSP_AKTE", "Akte durchsuchen", "Lieferschein", ["Lieferung eingetroffen."], 4]

    Beschreibbarer Notizblock, sofort
    ["INT_BSP_NOTIZ", "Notiz lesen", "Notizen", ["Abholung am Freitag."], "acex_intelitems_notepad"]

    Foto, 2,5 Sekunden
    ["INT_BSP_FOTO", "Foto prüfen", "Luftbild", ["images\intel\safran.jpg"], "acex_intelitems_photo", 2.5]

    Zwei Fotos mit eigenen Titeln, insgesamt 5 Sekunden Suchdauer
    ["INT_BSP_FOTOS", "Fotos prüfen", "Luftbild | Detail", [
        "images\intel\luftbild.jpg",
        "images\intel\detail.jpg"
    ], "acex_intelitems_photo", 5]
*/
[
    ["INT_01", "Kassenbuch prüfen", "Ausgaben September", [
        "02.09. Werkstatt südlich von Darya Yu – 45.000 AFN",
        "06.09. Abdul Rahim – 18.000 AFN",
        "11.09. Werkstatt südlich von Darya Yu – 32.000 AFN",
        "15.09. Abdul Rahim – 12.000 AFN",
        "Keine weitere Zahlung ohne Rücksprache. Rahim überzieht schon wieder."
    ], "acex_intelitems_notepad"],

    ["INT_02", "Aufnahme prüfen", "Satellitenaufnahme", [
        "Westlich des Flusses liegt ein langer, ummauerter Hof. Im Süden stehen mehrere Häuser, an der Nordmauer nur zwei.",
        "Das Haus in der Nordostecke ist rot eingekreist. Auf der Rückseite steht „Safran“."
    ]],

    ["INT_03", "Mobiltelefon durchsuchen", "Abdul Rahim · 17.09.", [
        "08:14  Karim, meine Männer warten noch immer auf ihr Geld.",
        "10:32  So kann ich die Arbeit an den Sprengsätzen nicht fortsetzen.",
        "14:47  Komm selbst zur Werkstatt. Westufer, bei den großen Felsen. Du kennst den Weg.",
        "18:03  Ich erwarte morgen eine Antwort."
    ]],

    ["INT_04", "Notiz lesen", "Samstag, 19. September", [
        "10 Uhr – Rahim treffen. Abrechnung für Safran prüfen.",
        "Gleich zum Haus auf der Flussseite gehen. Nicht wieder die Familien im vorderen Hof wecken.",
        "Die Kartenreferenz am unteren Rand ist abgerissen."
    ], "acex_intelitems_notepad"],

    ["INT_05", "Inventarliste prüfen", "Lager 17 · 14.09.2015", [
        "38 Sturmgewehre",
        "6 Maschinengewehre",
        "4 Panzerabwehrwaffen",
        "27 Munitionskisten",
        "43 Handgranaten",
        "Zwei Kisten durch Feuchtigkeit beschädigt. Ersatz beantragt.",
        "Geprüft von Farid Azizi"
    ]],

    ["INT_06", "Laptop durchsuchen", "Bestand_September.xls", [
        "03 | Kunduz | Handelswaren vollständig",
        "09 | Darya Yu | Ernteabrechnung fehlt",
        "17 | Nordostrand der South Dara Desert | Sonderbestand",
        "Letzte Kontrolle am 14.09. durch F. Azizi. Reparatur noch nicht genehmigt."
    ]],

    ["INT_07", "Brief lesen", "Reparaturantrag", [
        "Karim,",
        "das Dach ist noch immer undicht. Zwei Kisten sind nass geworden. Dazu kommt der Staub von der Hauptstraße.",
        "Der Handwerker kennt unseren Hof an der Abzweigung nach Naqel. Darf ich ihn endlich bestellen?",
        "Farid"
    ]],

    ["INT_08", "Notizbuch lesen", "Hamidullah · 12.09.", [
        "Erster Tag bei Azizi. Das Geld kommt wohl von Muhtaram.",
        "Ein Hof im anderen. Im kleinen Hof hängen rote und blaue Sonnendächer.",
        "Ich bewache das einzelne Haus im äußeren Hof, hinten bei den hohen Bäumen. Dort liegen die Waffen."
    ], "acex_intelitems_notepad"],

    ["INT_09", "Bericht prüfen", "Vertraulich · September", [
        "Safran – Abdul Rahim",
        "Offene Löhne verzögern die Herstellung weiterer Sprengsätze.",
        "Lager 17 – Farid Azizi",
        "Waffenbestand vollständig. Dachreparatur dringend.",
        "Beide Posten bezahle ich privat. Weitere Ausgaben nur mit meiner Zustimmung.",
        "K. Muhtaram"
    ]],

    ["INT_10", "Brief lesen", "An meinen Bruder", [
        "Seit Rashids Tod denke ich jeden Tag an seine Familie. Manelia hat einen guten Mann ermordet und erwartet nun, dass ich ihm die Hand reiche.",
        "Am Freitag will er zu mir kommen. Wenn alles gut geht, sind wir ihn bis dahin los.",
        "Karim"
    ]],

    ["INT_11", "Beleg prüfen", "Quittung · 15.09.2015", [
        "Von Karim Muhtaram habe ich heute 350.000 AFN in bar erhalten.",
        "Vermittlung und Weitergabe der vereinbarten Informationen sind damit vollständig bezahlt.",
        "Latif Hamidi"
    ]],

    ["INT_12", "Tagebuch lesen", "17. September 2015", [
        "Latif sagt, die Amerikaner kennen Manelias Weg und die Uhrzeit des Treffens. Er wird mein Haus nie erreichen.",
        "Sie suchen Männer, die mit Gewehren vor Kameras stehen. Für sie bin ich nur ein Händler.",
        "Morgen bekommt Rashid seine Gerechtigkeit."
    ], "acex_intelitems_notepad"],

    ["INT_13", "Vertrag prüfen", "Vereinbarung · 18.09.", [
        "Karim Muhtaram stellt 1.500.000 AFN zur Begleichung offener Schulden bereit.",
        "Panas Manelia erkennt Muhtaram als regionalen Anführer an. Künftige Ausgaben und organisatorische Entscheidungen bedürfen dessen Zustimmung.",
        "Karim Muhtaram – unterzeichnet",
        "Panas Manelia – ______________"
    ]],

    ["INT_14", "Bericht lesen", "Vertraulich · 13.09.", [
        "Seit fast zwei Monaten hat Manelia keinen Sold gezahlt. Sieben Männer sind fort. Zwei seiner engsten Vertrauten widersprechen ihm inzwischen offen.",
        "Gestern soll er einen Mann zusammengeschlagen haben, der seinen Lohn verlangte."
    ]],

    ["INT_15", "Unterlagen prüfen", "Yusuf al-Hakim", [
        "Letzte Zahlung aus dem Ausland an Manelia am 21. Juli 2015.",
        "Seit dem 3. August keine Antwort. Das Büro steht leer, die Familie ist fort.",
        "Das Gerücht über eine Festnahme konnte niemand bestätigen. Vom Geld fehlt jede Spur."
    ]],

    ["INT_16", "Straßenkarte prüfen", "Sechs Markierungen", [
        "01 und 02 liegen am Kunduz-Fluss. Eine Markierung liegt südlich von Darya Yu, die andere weiter nördlich.",
        "Drei Kreise am Wüstenrand liegen bei der Straße nach Naqel, bei Gozer Hala und weiter westlich.",
        "Der letzte Kreis liegt im Ortskern von Kunduz. Die Legende fehlt."
    ]],

    ["INT_17", "Fotografien sichten", "Karim und Abdul Rahim | Karim und Farid Azizi", [
        "images\int17_rahim.jpg",
        "images\int17_azizi.jpg"
    ], "acex_intelitems_photo", 5],

    ["INT_18", "Liste prüfen", "Vermisste · Juli bis September", [
        "Rashid Ahmadi – Geschäftsmann",
        "Mohammad Salim – Dorfältester",
        "Jamal Wali – Lehrer",
        "Nasir Akbar – Polizeibeamter",
        "Wahid Karimi – Landwirt",
        "Drei Hinrichtungen sind vermerkt. Neben Rashids Namen steht „Persönlich durch Manelia vollstreckt“."
    ]],

    ["INT_19", "Geschäftsbücher prüfen", "Muhtaram Trading Company", [
        "August 2015 – Agrarwaren, Baustoffe und Textilien",
        "Umsatz        8.450.000 AFN",
        "Ausgaben      5.230.000 AFN",
        "Reingewinn    3.220.000 AFN",
        "Zwei weitere Lieferfahrzeuge genehmigt.",
        "Karim Muhtaram"
    ]],

    ["INT_20", "Familienbrief lesen", "Ein Brief von Amina", [
        "Lieber Karim,",
        "Mutter geht es besser. Sie soll sich noch ein paar Wochen schonen. Mariam fragt jeden Tag nach dir. Sie will dir vorlesen, wenn du kommst.",
        "Danke für das Geld und die Medikamente.",
        "Deine Schwester Amina"
    ]]
]
