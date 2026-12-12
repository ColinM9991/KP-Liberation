/*
    File: fn_command_registerPermission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a permission to the permission system. Modules call it from their preInit on every machine.

    Parameter(s):
        _key - Unique permission key [STRING, defaults to ""]
        _header - Stringtable key of the column title [STRING, defaults to ""]
        _tooltip - Stringtable key of the column tooltip [STRING, defaults to ""]
        _default - Value for players and saves that have no entry yet [BOOL, defaults to false]

    Returns:
        Nothing
*/

params [
    ["_key", "", [""]],
    ["_header", "", [""]],
    ["_tooltip", "", [""]],
    ["_default", false, [false]]
];

if (_key isEqualTo "" || {_key in KPLIB_command_permissionTypes}) exitWith {};

KPLIB_command_permissionTypes set [_key, [_key, _header, _tooltip, _default]];
KPLIB_command_permissionOrder pushBack _key;
