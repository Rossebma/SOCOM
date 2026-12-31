// [Profil-ID, Kistentyp, Bodenposition XY] -> Objekt oder objNull. Nur Server.
params ["_id", "_type", "_xy"];
if (isRemoteExecuted && {remoteExecutedOwner != 2}) exitWith {objNull};
if (!isServer || {!SOCOM_suppliesEnabled} || {!(_type in SOCOM_crateTypes)}) exitWith {objNull};
if (!(_xy isEqualTypeArray [0,0]) || {_xy findIf {!finite _x || {_x < 0} || {_x > worldSize}} >= 0}) exitWith {objNull};
private _box = createVehicle [_type, [_xy select 0, _xy select 1, 0], [], 0, "NONE"];
if (isNull _box) exitWith {objNull};
if !([_box, _id] call SOCOM_fnc_addSupplyCrate) exitWith {deleteVehicle _box; objNull};
_box
