// Eden: [this, "INT_06"] call SOCOM_fnc_addIntel;
if (!SOCOM_intelEnabled) exitWith {false};
params [["_object", objNull, [objNull]], ["_id", "", [""]], ["_offset", [0,0,0], [[]], [3]]];
_id = toUpper _id;
if (isNull _object || {!(_id in SOCOM_intelEntries)}) exitWith {
    diag_log format ["[SOCOM Intel] Unknown ID or missing object: %1 / %2", _id, _object];
    false
};
if (!isNil {_object getVariable "SOCOM_intelID"}) exitWith {
    (_object getVariable "SOCOM_intelID") isEqualTo _id
};
// Local binding on each machine, including the server.
_object setVariable ["SOCOM_intelID", _id];
_object setVariable ["SOCOM_intelOffset", _offset];
if (!hasInterface) exitWith {true};
private _action = [
    "SOCOM_SearchIntel", (SOCOM_intelEntries get _id) select 0, "",
    {
        params ["_target", "_player"];
        if (isServer) then {
            [_target, _player] call SOCOM_fnc_collectIntel;
        } else {
            [_target, _player] remoteExecCall ["SOCOM_fnc_collectIntel", 2];
        };
    },
    {
        params ["_target"];
        !(_target getVariable ["SOCOM_intelTaken", false])
    },
    {}, [], _offset, 3
] call ace_interact_menu_fnc_createAction;
[_object, 0, [], _action] call ace_interact_menu_fnc_addActionToObject;
true
