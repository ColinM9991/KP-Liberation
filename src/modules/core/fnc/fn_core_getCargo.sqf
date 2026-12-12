/*
    File: fn_core_getCargo.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the cargo inventory of an object, including what is stored inside the uniforms, vests and backpacks in it.

    Parameter(s):
        _object - Object to read [OBJECT, defaults to objNull]

    Returns:
        [magazines with ammo, items, weapons with attachments, backpacks, [container class, cargo] pairs] [ARRAY]
*/

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object) exitWith {[]};

[
    magazinesAmmoCargo _object,
    getItemCargo _object,
    weaponsItemsCargo _object,
    getBackpackCargo _object,
    (everyContainer _object) apply {[_x select 0, [_x select 1] call KPLIB_fnc_core_getCargo]}
]
