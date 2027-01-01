if (!hasInterface) exitWith {};
if (SOCOM_intelEnabled && {count SOCOM_intelEntries > 0}) then {
    ["SOCOM_intelFeedback", {
        params ["_message"];
        systemChat _message;
    }] call CBA_fnc_addEventHandler;

    private _photoScale = missionNamespace getVariable ["SOCOM_intelPhotoScale", 2];
    if (_photoScale > 1) then {
        [{
            if (!visibleMap) exitWith {};
            (_this select 0) params ["_photoScale"];

            {
                private _photo = _x;
                if (isNull _photo
                    || {toLowerANSI (ctrlClassName _photo) != "ace_intelitems_rscphoto"}
                    || {_photo getVariable ["SOCOM_intelPhotoResized", false]}) then {continue};

                (ctrlPosition _photo) params ["_xPos", "_yPos", "_width", "_height"];
                private _scale = _photoScale min (0.9 * safeZoneW / _width) min (0.9 * safeZoneH / _height);
                private _newWidth = _width * _scale;
                private _newHeight = _height * _scale;
                private _left = (_xPos + (_width - _newWidth) / 2) max safeZoneX min (safeZoneX + safeZoneW - _newWidth);
                private _top = (_yPos + (_height - _newHeight) / 2) max safeZoneY min (safeZoneY + safeZoneH - _newHeight);
                _photo ctrlSetPosition [_left, _top, _newWidth, _newHeight];
                _photo ctrlCommit 0;

                // Child positions are relative to the group and do not scale with it.
                {
                    _x ctrlSetPosition ((ctrlPosition _x) apply {_x * _scale});
                    _x ctrlCommit 0;
                } forEach (allControls _photo);
                _photo setVariable ["SOCOM_intelPhotoResized", true];
            } forEach (missionNamespace getVariable ["ace_intelitems_controlsGroups", []]);
        }, 0.1, [_photoScale]] call CBA_fnc_addPerFrameHandler;
    };
};
[] call SOCOM_fnc_registerZeusMenu;
