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
[{
    params ["_object", "_id", "_offset"];
    if (isNull _object) exitWith {};

    removeAllActions _object;
    _object lockInventory true;
    _object setVariable ["ace_interact_menu_actions", []];

    // ACE caches config actions by type. Preserve the original modifier for other objects.
    private _type = typeOf _object;
    if !(_type in SOCOM_intelFilteredClasses) then {
        [_object] call ace_interact_menu_fnc_compileMenu;
        private _actions = ace_interact_menu_ActNamespace getOrDefault [_type, []];
        private _filteredActions = _actions apply {
            _x params ["_data", "_children"];
            private _filteredData = +_data;
            _filteredData set [10, compile format [
                "if (!isNil {(_this select 0) getVariable 'SOCOM_intelID'}) exitWith {(_this select 3) set [4, {false}]}; _this call %1",
                _data select 10
            ]];
            [_filteredData, _children]
        };
        ace_interact_menu_ActNamespace set [_type, _filteredActions];
        SOCOM_intelFilteredClasses set [_type, true];
    };

    (SOCOM_intelEntries get _id) params ["_label", "", "", "", "_duration"];
    private _action = [
        "SOCOM_SearchIntel", _label, "",
        {
            params ["_target", "_player", "_actionArgs"];
            _actionArgs params ["_label", "_duration", "_offset"];
            private _args = [_target, _player, _offset];
            private _finish = {
                params ["_args"];
                _args params ["_target", "_player"];
                if (isServer) then {
                    [_target, _player] call SOCOM_fnc_collectIntel;
                } else {
                    [_target, _player] remoteExecCall ["SOCOM_fnc_collectIntel", 2];
                };
            };

            if (_duration <= 0) exitWith {[_args] call _finish};
            [_duration, _args, _finish, {}, _label, {
                params ["_args"];
                _args params ["_target", "_player", "_offset"];
                !isNull _target
                    && {!(_target getVariable ["SOCOM_intelTaken", false])}
                    && {_player distance (_target modelToWorld _offset) <= 4}
            }] call ace_common_fnc_progressBar;
        },
        {
            params ["_target"];
            !(_target getVariable ["SOCOM_intelTaken", false])
        },
        {}, [_label, _duration, _offset], _offset, 3
    ] call ace_interact_menu_fnc_createAction;
    [_object, 0, [], _action] call ace_interact_menu_fnc_addActionToObject;
}, [_object, _id, _offset]] call CBA_fnc_execNextFrame;
true
