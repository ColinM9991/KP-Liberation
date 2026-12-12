/*
    File: fn_command_convertLegacyPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Converts permission entries saved with six fixed flags to entries keyed by permission name.

    Parameter(s):
        _permissions - Saved permission entries [ARRAY, defaults to []]

    Returns:
        Converted permission entries [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_permissions", [], [[]]]
];

private _legacyKeys = PERMISSION_LEGACY_KEYS;
private _converted = [];

{
    _x params [["_uid", "", [""]], ["_name", "", [""]], ["_flags", [], [[]]]];

    if (_flags isNotEqualTo [] && {(_flags select 0) isEqualType true}) then {
        private _legacyFlags = _flags;
        _flags = [];

        {
            _flags pushBack [_x, _legacyFlags param [_forEachIndex, false]];
        } forEach _legacyKeys;
    };

    _converted pushBack [_uid, _name, _flags];
} forEach _permissions;

_converted
