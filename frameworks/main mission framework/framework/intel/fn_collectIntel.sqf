// Unscheduled server call. Never accept item type or text from a client.
if (!isServer || {!SOCOM_intelEnabled}) exitWith {};
params [["_object", objNull, [objNull]], ["_unit", objNull, [objNull]]];
if (isNull _object || {!isPlayer _unit} || {!alive _unit}) exitWith {};
if (isRemoteExecuted && {remoteExecutedOwner != owner _unit}) exitWith {};
private _id = _object getVariable ["SOCOM_intelID", ""];
if !(_id in SOCOM_intelEntries) exitWith {};
private _point = _object modelToWorld (_object getVariable ["SOCOM_intelOffset", [0,0,0]]);
if ((_unit distance _point) > 4) exitWith {};
private _notify = {
    ["SOCOM_intelFeedback", [_this], _unit] call CBA_fnc_targetEvent;
};
if (_object getVariable ["SOCOM_intelTaken", false]) exitWith {
    "Der Fund wurde bereits gesichert." call _notify;
};
(SOCOM_intelEntries get _id) params ["", "_header", "_items", "_item"];
private _granted = _object getVariable ["SOCOM_intelGrantedCount", 0];
private _remaining = count _items - _granted;
if !(_unit canAdd [_item, _remaining]) exitWith {
    (format ["Zu wenig Platz im Inventar für %1 Gegenstand/Gegenstände. Der Fund bleibt verfügbar.", _remaining]) call _notify;
};

private _previouslyGranted = _granted;
{
    _x params ["_title", "_data"];
    if !([_unit, _item, _data, _title] call ace_intelitems_fnc_addIntel) exitWith {};
    _granted = _granted + 1;
    _object setVariable ["SOCOM_intelGrantedCount", _granted];
} forEach (_items select [_granted]);

if (_granted < count _items) exitWith {
    if (_granted > _previouslyGranted) then {
        "Ein Teil des Fundes wurde gesichert. Versuche es für die übrigen Gegenstände erneut." call _notify;
    } else {
        "Aufnahme fehlgeschlagen. Der Fund bleibt verfügbar." call _notify;
    };
};

_object setVariable ["SOCOM_intelTaken", true, true];
deleteVehicle _object;
if (count _items > 1) then {
    (format ["Fotos gesichert: %1", _granted - _previouslyGranted]) call _notify;
} else {
    (format ["Gesichert: %1", _header]) call _notify;
};
