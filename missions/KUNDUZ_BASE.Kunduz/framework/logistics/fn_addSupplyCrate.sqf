// [Kiste oder Fahrzeug, Profil-ID] -> BOOL. Nur der Server befüllt das Objekt.
params [["_box", objNull, [objNull]], ["_id", "", [""]]];
if (isRemoteExecuted && {remoteExecutedOwner != 2}) exitWith {false};
if (canSuspend) exitWith {[SOCOM_fnc_addSupplyCrate, _this] call CBA_fnc_directCall};
if (!isServer || {!SOCOM_suppliesEnabled} || {isNull _box}) exitWith {false};
if (getNumber (configOf _box >> "maximumLoad") <= 0) exitWith {
    diag_log format ["[SOCOM] %1 hat keinen Laderaum.", typeOf _box];
    false
};
if !(isNil {_box getVariable "SOCOM_supplyId"}) exitWith {
    (_box getVariable "SOCOM_supplyId") isEqualTo _id
};
private _rows = [_id] call SOCOM_fnc_loadSupplyProfile;
if (_rows isEqualTo []) exitWith {false};
// Inventar erst nach vollständiger Prüfung des Profils ersetzen.
_box setVariable ["SOCOM_supplyId", _id];
clearWeaponCargoGlobal _box;
clearMagazineCargoGlobal _box;
clearItemCargoGlobal _box;
clearBackpackCargoGlobal _box;
{
    _x params ["_kind", "_class", "_quantity"];
    switch (_kind) do {
        case "weapon": {_box addWeaponCargoGlobal [_class, _quantity]};
        case "magazine": {_box addMagazineCargoGlobal [_class, _quantity]};
        case "item": {_box addItemCargoGlobal [_class, _quantity]};
        case "backpack": {_box addBackpackCargoGlobal [_class, _quantity]};
    };
} forEach _rows;
true
