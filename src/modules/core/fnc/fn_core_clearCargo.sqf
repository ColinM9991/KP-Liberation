/*
    File: fn_core_clearCargo.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Empties the cargo of an object. ACE crates are skipped, and vehicles are only emptied when the clear cargo parameter is on, unless forced.

    Parameter(s):
        _obj - Object to empty [OBJECT, defaults to objNull]
        _force - Empty it regardless of type and parameter [BOOL, defaults to false]

    Returns:
        Nothing
*/

params [
    ["_obj", objNull, [objNull]],
    ["_force", false, [false]]
];

if (isNull _obj) exitWith {
    ["Null object given", "ERROR"] call KPLIB_fnc_core_log;
};

private _type = typeOf _obj;

if (_force || {!(_type in KPLIB_ace_crates) && {KPLIB_param_clearCargo || {!(_type isKindOf "AllVehicles")}}}) then {
    clearWeaponCargoGlobal _obj;
    clearMagazineCargoGlobal _obj;
    clearBackpackCargoGlobal _obj;
    clearItemCargoGlobal _obj;
};
