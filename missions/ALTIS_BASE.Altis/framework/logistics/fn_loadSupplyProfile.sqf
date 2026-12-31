// [Profil-ID] -> Liste [Kategorie, Klasse, Menge], bei Fehler []. Lokal, synchron.
params [["_id", "", [""]]];
if !([_id] call SOCOM_fnc_validProfileId) exitWith {diag_log "[SOCOM] Ungültige Kistenprofil-ID."; []};
private _path = format ["config\supplies\%1.txt", _id];
if !(fileExists _path) exitWith {diag_log format ["[SOCOM] Datei fehlt: %1", _path]; []};

private _rows = [];
private _seen = [];
private _failed = false;
private _lineNumber = 0;
private _start = 0;
private _source = (loadFile _path) + toString [10];
while {_start < count _source && {!_failed}} do {
    _lineNumber = _lineNumber + 1;
    private _end = _source find [toString [10], _start];
    private _line = _source select [_start, _end - _start];
    _start = _end + 1;
    private _fields = _line splitString (toString [9, 13, 32]);
    if (_fields isNotEqualTo []) then {
        _fields params ["_class", ["_amount", ""]];
        private _digits = toArray _amount;
        private _quantity = parseNumber _amount;
        private _category = "";
        if (isClass (configFile >> "CfgMagazines" >> _class)) then {
            _category = "magazine";
        };
        if (isClass (configFile >> "CfgGlasses" >> _class)) then {
            _category = "item";
        };
        private _weapon = configFile >> "CfgWeapons" >> _class;
        if (isClass _weapon) then {
            _category = if (getNumber (_weapon >> "type") in [1, 2, 4]) then {"weapon"} else {"item"};
        };
        if (getNumber (configFile >> "CfgVehicles" >> _class >> "isBackpack") == 1) then {
            _category = "backpack";
        };
        _failed = count _fields != 2 || {_digits isEqualTo []} ||
            {_digits findIf {_x < 48 || {_x > 57}} >= 0} ||
            {_quantity <= 0 || {_quantity > 16777215}} || {_category == ""} || {toLower _class in _seen};
        if (!_failed) then {
            _rows pushBack [_category, _class, _quantity];
            _seen pushBack toLower _class;
        };
    };
};
if (_failed || {_rows isEqualTo []}) exitWith {
    diag_log format ["[SOCOM] %1, Zeile %2: Klasse oder Stückzahl ungültig, doppelt oder Profil leer.", _path, _lineNumber];
    []
};
_rows
