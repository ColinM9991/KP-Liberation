/*
    File: fn_resources_getStoredAmounts.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the resources in the crates of a storage area.

    Parameter(s):
        _storage - Storage area [OBJECT, defaults to objNull]

    Returns:
        Supplies, ammo and fuel [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_storage", objNull, [objNull]]
];

private _amounts = [0, 0, 0];

{
    private _index = CRATE_CLASSES find (typeOf _x);

    if (_index isNotEqualTo -1) then {
        _amounts set [_index, (_amounts select _index) + (_x getVariable ["KPLIB_crate_value", 0])];
    };
} forEach attachedObjects _storage;

_amounts
