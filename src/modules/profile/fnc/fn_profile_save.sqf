/*
    File: fn_profile_save.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_save handler. Stores the profiles of the types that are kept over a restart.

    Parameter(s):
        _data - Save data to fill [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

private _saved = [];

{
    private _type = _x getVariable ["type", ""];

    if ((GVAR(types) get _type) getOrDefault ["persistent", false]) then {
        _saved pushBack [
            _type,
            SIDES find (_x getVariable ["side", sideUnknown]),
            _x getVariable ["position", [0, 0, 0]],
            _x getVariable ["route", []],
            _x getVariable ["routeIndex", 0],
            _x getVariable ["speed", 0],
            (_x getVariable ["data", createHashMap]) toArray false
        ];
    };
} forEach GVAR(profiles);

_data set ["profiles", _saved];
