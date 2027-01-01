if (!hasInterface) exitWith {};

["SOCOM_briefingApplySlide", {
    params ["_screen", "_textureSlot", "_path"];
    if (!isNull _screen) then {
        // Resolve the mission-relative path on each player's machine.
        _screen setObjectTexture [_textureSlot, _path];
    };
}] call CBA_fnc_addEventHandler;
