// Server-Endpunkt. Absender, Kurator, Ziele und Profilauswahl bei jeder Anfrage prüfen.
if (!isServer || {!SOCOM_zeusEnabled} || {!isRemoteExecuted} || {isRemoteExecutedJIP}) exitWith {};
params [["_sender", objNull, [objNull]], ["_seq", -1, [0]], ["_action", "", [""]], ["_values", [], [[]]], ["_position", [], [[]]]];
if (isNull _sender || {!isPlayer _sender} || {owner _sender != remoteExecutedOwner}) exitWith {};
private _curator = getAssignedCuratorLogic _sender;
if (isNull _curator || {getAssignedCuratorUnit _curator != _sender}) exitWith {};
if (!finite _seq || {_seq <= (_sender getVariable ["SOCOM_lastZeusRequest", -1])}) exitWith {};
_sender setVariable ["SOCOM_lastZeusRequest", _seq];
private _reply = "Ungültige Anfrage.";
private _placementQueued = false;
if (_action == "message" && {count _values == 2}) then {
    _values params ["_target", "_message"];
    if (_target isEqualTypeArray ["", grpNull] && {_message isEqualType ""} && {count _message <= 500} && {trim _message != ""}) then {
        _target params ["_scope", "_group"];
        private _players = allPlayers select {
            !(_x isKindOf "HeadlessClient_F") && {(_scope == "all") || {_scope == "group" && {group _x == _group}}}
        };
        _reply = "Keine Spieler im gewählten Ziel.";
        if (_players isNotEqualTo []) then {
            [format ["[Zeus] %1", _message]] remoteExecCall ["SOCOM_fnc_deliverMessage", _players];
            _reply = format ["Nachricht an %1 Spieler gesendet.", count _players];
        };
    } else {
        _reply = "Nachricht oder Empfänger ungültig (1 bis 500 Zeichen).";
    };
};
if (_action == "crate" && {SOCOM_suppliesEnabled} && {count _values == 2}) then {
    _values params ["_id", "_type"];
    private _profiles = parseSimpleArray (loadFile "config\supplies\index.sqf");
    if (_id in _profiles && {_type in SOCOM_crateTypes} && {_position isEqualTypeArray [0,0,0]} && {_position findIf {!finite _x} == -1}) then {
        private _xy = _position select [0,2];
        if (_xy findIf {_x < 0 || {_x > worldSize}} == -1) then {
            // Nur geprüfte Daten verlassen den Netzwerkhandler. Das Backend akzeptiert lokale Aufrufe.
            [{
                params ["_sender", "_curator", "_id", "_type", "_xy"];
                if (isNull _sender || {getAssignedCuratorLogic _sender != _curator} || {isNull _curator}) exitWith {};
                private _box = [_id, _type, _xy] call SOCOM_fnc_spawnSupplyCrate;
                private _result = "Erstellung fehlgeschlagen. Profil im Server-RPT prüfen.";
                if (!isNull _box) then {
                    _curator addCuratorEditableObjects [[_box], false];
                    _result = format ["Kiste mit Profil %1 bei %2 erstellt.", _id, mapGridPosition _box];
                };
                [format ["[SOCOM] %1", _result]] remoteExecCall ["SOCOM_fnc_deliverMessage", _sender];
            }, [_sender, _curator, _id, _type, _xy]] call CBA_fnc_execNextFrame;
            _placementQueued = true;
        };
    };
};
if (!_placementQueued) then {
    [format ["[SOCOM] %1", _reply]] remoteExecCall ["SOCOM_fnc_deliverMessage", _sender];
};
