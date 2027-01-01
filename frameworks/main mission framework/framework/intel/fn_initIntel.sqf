// Load before Eden object init fields run.
SOCOM_intelEntries = createHashMap;
SOCOM_intelFilteredClasses = createHashMap;
if (!SOCOM_intelEnabled) exitWith {};
private _patches = configFile >> "CfgPatches";
if (!isClass (_patches >> "ace_intelitems") || {!isClass (_patches >> "cba_events")}) exitWith {
    diag_log "[SOCOM Intel] ACE Intel Items oder CBA Events fehlt; Modul nicht geladen.";
};
private _rows = call compile preprocessFileLineNumbers "config\intel.sqf";
{
    _x params ["_id", "_label", "_header", "_lines"];
    _id = toUpper _id;
    private _item = _x param [4, "acex_intelitems_document"];
    private _duration = _x param [5, 0];
    if (_item isEqualType 0 && {count _x == 5}) then {
        _duration = _item;
        _item = "acex_intelitems_document";
    };
    if (count _x > 6 || {!(_item isEqualType "")} || {!(_duration isEqualType 0)} || {_duration < 0}) then {
        diag_log format ["[SOCOM Intel] Ungültiger Gegenstand oder ungültige Suchdauer: %1", _id];
        continue;
    };
    if (_id in SOCOM_intelEntries || {getNumber (configFile >> "CfgMagazines" >> _item >> "ace_intelitems_intel") != 1}) then {
        diag_log format ["[SOCOM Intel] Duplicate ID or invalid ACE item: %1 / %2", _id, _item];
        continue;
    };

    private _items = [];
    if (toLowerANSI _item == "acex_intelitems_photo") then {
        private _photoCount = count _lines;
        if (_photoCount == 0 || {_lines findIf {!(_x isEqualType "") || {trim _x == ""}} >= 0}) then {
            diag_log format ["[SOCOM Intel] Ungültige Fotopfade: %1", _id];
            continue;
        };
        private _titles = (_header splitString "|") apply {trim _x};
        private _hasTitles = _photoCount > 1 && {count _titles == _photoCount} && {!("" in _titles)};
        {
            private _title = _header;
            if (_hasTitles) then {
                _title = _titles select _forEachIndex;
            } else {
                if (_photoCount > 1) then {
                    _title = format ["%1 (%2/%3)", _header, _forEachIndex + 1, _photoCount];
                };
            };
            _items pushBack [_title, trim _x];
        } forEach _lines;
    } else {
        _items = [[_header, _lines joinString (toString [10])]];
    };
    SOCOM_intelEntries set [_id, [_label, _header, _items, _item, _duration]];
} forEach _rows;
