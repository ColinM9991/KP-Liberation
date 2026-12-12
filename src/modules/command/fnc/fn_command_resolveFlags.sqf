/*
    File: fn_command_resolveFlags.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the full set of permission values of an entry, filling missing permissions from the default entry and the registered defaults.

    Parameter(s):
        _flags - [key, value] pairs of the entry [ARRAY, defaults to []]
        _defaults - [key, value] pairs of the default entry [ARRAY, defaults to []]

    Returns:
        Value by permission key [HASHMAP]
*/

params [
    ["_flags", [], [[]]],
    ["_defaults", [], [[]]]
];

private _resolved = createHashMap;

{
    _resolved set [_x, _y select 3];
} forEach KPLIB_command_permissionTypes;

{
    _resolved merge [createHashMapFromArray _x, true];
} forEach [_defaults, _flags];

_resolved
