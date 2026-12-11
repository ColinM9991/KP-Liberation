/*
    File: fn_resources_getStorageValues.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sums the supplies, ammo and fuel of the crates in a storage.

    Parameter(s):
        _storage - Storage area [OBJECT, defaults to objNull]

    Returns:
        Stored [supplies, ammo, fuel] [ARRAY]
*/

params [
    ["_storage", objNull, [objNull]]
];

private _values = [0, 0, 0];

{
    private _resource = KPLIB_crates find (toLower typeOf _x);

    if (_resource == -1) then {
        [format ["Invalid object (%1) at storage area", typeOf _x], "ERROR"] call KPLIB_fnc_core_log;
    } else {
        _values set [_resource, (_values select _resource) + (_x getVariable ["KPLIB_crate_value", 0])];
    };
} forEach attachedObjects _storage;

_values
