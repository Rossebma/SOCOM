// [Aktion, Position ASL] -> ZEN-Dialog. Bestätigung sendet genau eine Anfrage.
params ["_action", "_position"];
if (!hasInterface || {isNull (getAssignedCuratorLogic player)} || {isNull findDisplay 312}) exitWith {};
private _rows = [];
private _title = "";
if (_action == "message") then {
    private _groups = [];
    {if !(_x isKindOf "HeadlessClient_F") then {_groups pushBackUnique group _x}} forEach allPlayers;
    private _targets = [["all", grpNull]] + (_groups apply {["group", _x]});
    private _labels = ["Alle Spieler"] + (_groups apply {format ["%1 (%2)", groupId _x, side _x]});
    _rows = [["COMBO", "Empfänger", [_targets, _labels]], ["EDIT:MULTI", "Nachricht", ["", {_this}, 4]]];
    _title = "SOCOM – Nachricht senden";
};
if (_action == "crate" && {SOCOM_suppliesEnabled}) then {
    private _profiles = parseSimpleArray (loadFile "config\supplies\index.sqf");
    if (_profiles isNotEqualTo [] && {SOCOM_crateTypes isNotEqualTo []}) then {
        private _labels = SOCOM_crateTypes apply {getText (configFile >> "CfgVehicles" >> _x >> "displayName")};
        _rows = [["COMBO", "Inventarprofil", [_profiles, _profiles]], ["COMBO", "Kistentyp", [SOCOM_crateTypes, _labels]]];
        _title = format ["SOCOM – Kiste bei %1 platzieren", mapGridPosition (ASLToAGL _position)];
    };
};
if (_rows isEqualTo []) exitWith {systemChat "[SOCOM] Keine verfügbaren Kistenprofile oder Kistentypen."};
[_title, _rows, {
    params ["_values", "_context"];
    _context params ["_action", "_position", "_number"];
    [player, _number, _action, _values, _position] remoteExecCall ["SOCOM_fnc_requestZeusAction", 2];
}, {}, [_action, _position, (missionNamespace getVariable ["SOCOM_zeusSequence", 0]) + 1]] call zen_dialog_fnc_create;
SOCOM_zeusSequence = (missionNamespace getVariable ["SOCOM_zeusSequence", 0]) + 1;
