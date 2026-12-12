/*
    File: fn_profile_create.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates a virtual group that travels a looping route as data until a player comes close.

    Parameter(s):
        _type - Registered type of the profile [STRING, defaults to ""]
        _side - Side of the group [SIDE, defaults to sideUnknown]
        _position - Position the group starts at [ARRAY, defaults to [0, 0, 0]]
        _route - Positions the group travels in a loop [ARRAY of ARRAYs, defaults to []]
        _speed - Travel speed in metres per second [NUMBER, defaults to 0]
        _data - What the group consists of, read and written by the code of the type [HASHMAP, defaults to an empty hashmap]

    Returns:
        Profile, locationNull when the type is not registered [LOCATION]
*/

#include "..\defines.hpp"


params [
    ["_type", "", [""]],
    ["_side", sideUnknown, [sideUnknown]],
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_route", [], [[]]],
    ["_speed", 0, [0]],
    ["_data", createHashMap, [createHashMap]]
];

if !(_type in GVAR(types)) exitWith {
    [format ["Type %1 is not registered", _type], "PROFILE"] call KPLIB_fnc_core_log;

    locationNull
};

private _profile = [] call CBA_fnc_createNamespace;

_profile setVariable ["type", _type];
_profile setVariable ["side", _side];
_profile setVariable ["position", [_position select 0, _position select 1, 0]];
_profile setVariable ["route", _route];
_profile setVariable ["routeIndex", 0];
_profile setVariable ["speed", _speed];
_profile setVariable ["data", _data];
_profile setVariable ["group", grpNull];
_profile setVariable ["groups", []];
_profile setVariable ["isReal", false];
_profile setVariable ["spawnedAt", 0];
_profile setVariable ["movedAt", CBA_missionTime];
_profile setVariable ["removed", false];

GVAR(profiles) pushBack _profile;

_profile
