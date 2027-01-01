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
(SOCOM_intelEntries get _id) params ["_label", "_header", "_data", "_item"];
if !(_unit canAdd _item) exitWith {
    "Kein Platz im Inventar. Schaffe Platz und versuche es erneut." call _notify;
};
if ([_unit, _item, _data, _header] call ace_intelitems_fnc_addIntel) then {
    _object setVariable ["SOCOM_intelTaken", true, true];
    deleteVehicle _object;
    (format ["Gesichert: %1", _header]) call _notify;
} else {
    "Aufnahme fehlgeschlagen. Der Fund bleibt verfügbar." call _notify;
};
