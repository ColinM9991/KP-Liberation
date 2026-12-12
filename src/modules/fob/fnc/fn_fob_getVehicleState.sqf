/*
    File: fn_fob_getVehicleState.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the damage, fuel, turret ammunition and cargo of a saved vehicle or crate.

    Parameter(s):
        _object - Saved object [OBJECT, defaults to objNull]

    Returns:
        [damage, hitpoint damages, fuel, turret magazines, cargo], or an empty array for objects without a state to keep [ARRAY]
*/

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object || {!(_object isKindOf "AllVehicles") && {!(_object isKindOf "ReammoBox_F")}}) exitWith {[]};

[
    damage _object,
    (getAllHitPointsDamage _object) param [2, []],
    fuel _object,
    (magazinesAllTurrets _object) apply {[_x select 0, _x select 1, _x select 2]},
    [_object] call KPLIB_fnc_core_getCargo
]
