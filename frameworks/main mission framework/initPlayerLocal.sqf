if (!hasInterface) exitWith {};
if (SOCOM_intelEnabled && {count SOCOM_intelEntries > 0}) then {
    ["SOCOM_intelFeedback", {
        params ["_message"];
        systemChat _message;
    }] call CBA_fnc_addEventHandler;
};
[] call SOCOM_fnc_registerZeusMenu;
