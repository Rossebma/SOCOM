// Lokaler Einstieg über den registrierten ZEN-Kontextmenüpfad.
if (!hasInterface || {!SOCOM_zeusEnabled} || {!isNil "SOCOM_zeusMenu"}) exitWith {};
if (isNil "zen_context_menu_fnc_createAction" || {isNil "zen_dialog_fnc_create"}) exitWith {
    diag_log "[SOCOM] Zeus Enhanced fehlt. SOCOM-Zeusmenü inaktiv.";
};
private _parent = ["SOCOM_panel", "SOCOM", "", {}, {!isNull (getAssignedCuratorLogic player)}] call zen_context_menu_fnc_createAction;
SOCOM_zeusMenu = [_parent] call zen_context_menu_fnc_addAction;
{
    _x params ["_id", "_title"];
    private _action = [_id, _title, "", {
        params ["_position", "", "", "", "", "", "_action"];
        [_action, _position] call SOCOM_fnc_openZeusPanel;
    }, {true}, _id] call zen_context_menu_fnc_createAction;
    [_action, SOCOM_zeusMenu] call zen_context_menu_fnc_addAction;
} forEach [["message", "Nachricht senden"], ["crate", "Versorgungskiste platzieren"]];
