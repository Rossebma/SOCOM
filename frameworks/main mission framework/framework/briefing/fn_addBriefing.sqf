// Eden: [this] call SOCOM_fnc_addBriefing;
// Optional: [this, 1, [0, 0, 0.4]] call SOCOM_fnc_addBriefing;
params [
    ["_screen", objNull, [objNull]],
    ["_textureSlot", 0, [0, ""]],
    ["_actionPosition", [0, 0, 0], [[], ""], 3]
];

if (isNull _screen) exitWith {false};
if (!isNil {_screen getVariable "SOCOM_briefingTextureSlot"}) exitWith {true};

_screen setVariable ["SOCOM_briefingTextureSlot", _textureSlot];
if (!hasInterface) exitWith {true};

[{
    params ["_screen", "_actionPosition"];
    if (isNull _screen || {isNil "ace_interact_menu_fnc_addActionToObject"}) exitWith {};

    private _slides = [] call SOCOM_fnc_briefingSlides;
    if (_slides isEqualTo []) exitWith {
        diag_log "[SOCOM Briefing] Keine Folien in images\briefing gefunden.";
    };

    private _briefingAction = [
        "SOCOM_Briefing", "Briefing", "", {}, {true}, {}, [], _actionPosition, 4
    ] call ace_interact_menu_fnc_createAction;
    private _parentPath = [_screen, 0, [], _briefingAction] call ace_interact_menu_fnc_addActionToObject;

    {
        _x params ["_number"];
        private _slideAction = [
            format ["SOCOM_BriefingSlide_%1", _number], format ["Folie %1", _number], "",
            {
                params ["_target", "_player", "_number"];
                if (isServer) then {
                    [_target, _number] call SOCOM_fnc_selectBriefingSlide;
                } else {
                    [_target, _number] remoteExecCall ["SOCOM_fnc_selectBriefingSlide", 2];
                };
            },
            {true}, {}, _number, _actionPosition, 4
        ] call ace_interact_menu_fnc_createAction;
        [_screen, 0, _parentPath, _slideAction] call ace_interact_menu_fnc_addActionToObject;
    } forEach _slides;
}, [_screen, _actionPosition]] call CBA_fnc_execNextFrame;

true
