if (!isServer) exitWith {};
params [["_screen", objNull, [objNull]], ["_number", 0, [0]]];
if (isNull _screen || {isNil {_screen getVariable "SOCOM_briefingTextureSlot"}}) exitWith {};

private _slides = [] call SOCOM_fnc_briefingSlides;
private _index = _slides findIf {(_x select 0) isEqualTo _number};
if (_index < 0) exitWith {};

private _textureSlot = _screen getVariable "SOCOM_briefingTextureSlot";
private _path = (_slides select _index) select 1;
private _jipId = _screen getVariable ["SOCOM_briefingJipId", _screen];

// The first event ties its JIP entry to the object. Later selections replace that entry.
_jipId = ["SOCOM_briefingApplySlide", [_screen, _textureSlot, _path], _jipId] call CBA_fnc_globalEventJIP;
_screen setVariable ["SOCOM_briefingJipId", _jipId];
