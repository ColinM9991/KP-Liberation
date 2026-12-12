/*
    File: fn_command_getDefaultFlags.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the permission values of the default entry in a permission list.

    Parameter(s):
        _permissions - Permission entries [ARRAY, defaults to []]

    Returns:
        [key, value] pairs, or an empty array when there is no default entry [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_permissions", [], [[]]]
];

private _index = _permissions findIf {(_x select PERMISSION_UID) isEqualTo PERMISSION_DEFAULT_UID};

if (_index isEqualTo -1) exitWith {[]};

_permissions select _index select PERMISSION_FLAGS
