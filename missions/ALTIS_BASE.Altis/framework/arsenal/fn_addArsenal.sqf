// [Objekt, Profil-ID (optional)] -> BOOL. Der Server registriert einmal, ACE übernimmt JIP.
params [["_box", objNull, [objNull]], ["_id", "default", [""]]];
if (isRemoteExecuted && {remoteExecutedOwner != 2}) exitWith {false};
// Registrierung und ACE-Aufruf auch bei parallelen scheduled Aufrufern zusammenhalten.
if (!isServer || {!SOCOM_arsenalEnabled} || {isNull _box}) exitWith {false};
if (canSuspend) exitWith {[SOCOM_fnc_addArsenal, _this] call CBA_fnc_directCall};
if !(isNil {_box getVariable "SOCOM_arsenalId"}) exitWith {
    (_box getVariable "SOCOM_arsenalId") isEqualTo _id
};
if !([_id] call SOCOM_fnc_validProfileId) exitWith {diag_log "[SOCOM] Ungültige Arsenal-ID."; false};
private _path = format ["config\arsenal\%1.sqf", _id];
if !(fileExists _path) exitWith {
    diag_log format ["[SOCOM] Arsenalprofil fehlt: %1.", _path];
    false
};
if (isNil "ace_arsenal_fnc_initBox") exitWith {diag_log "[SOCOM] ACE-Arsenal fehlt."; false};
private _items = parseSimpleArray (loadFile _path);
if (_items isEqualTo [] || {_items findIf {!(_x isEqualType "") || {_x == ""}} >= 0}) exitWith {
    diag_log format ["[SOCOM] Arsenalprofil %1 muss ein nicht leeres Array aus Klassennamen sein.", _path];
    false
};
private _roots = ["CfgWeapons", "CfgMagazines", "CfgVehicles", "CfgGlasses"] apply {configFile >> _x};
private _available = [];
private _missing = [];
{
    private _item = _x;
    if (_roots findIf {isClass (_x >> _item)} >= 0) then {
        _available pushBack _item;
    } else {
        _missing pushBack _item;
    };
} forEach _items;
if (_missing isNotEqualTo []) then {
    diag_log format ["[SOCOM] Arsenalprofil %1: %2 von %3 Klassen fehlen. Erste fehlende Klassen: %4.",
        _path, count _missing, count _items, _missing select [0, 20]];
};
if (_available isEqualTo []) exitWith {false};
_box setVariable ["SOCOM_arsenalId", _id];
[_box, _available, true] call ace_arsenal_fnc_initBox;
true
