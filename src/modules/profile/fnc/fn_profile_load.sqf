/*
    File: fn_profile_load.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_load handler. Restores the saved profiles as virtual groups.

    Parameter(s):
        _data - Save data [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

{
    _x params [
        ["_type", "", [""]],
        ["_sideIndex", -1, [0]],
        ["_position", [0, 0, 0], [[]]],
        ["_route", [], [[]]],
        ["_routeIndex", 0, [0]],
        ["_speed", 0, [0]],
        ["_values", [], [[]]]
    ];

    private _side = [SIDES, _sideIndex, sideUnknown] call KPLIB_fnc_core_selectOrDefault;
    private _profile = [_type, _side, _position, _route, _speed, createHashMapFromArray _values] call KPLIB_fnc_profile_create;

    if (!isNull _profile) then {
        _profile setVariable ["routeIndex", _routeIndex];
    };
} forEach (_data getOrDefault ["profiles", []]);
