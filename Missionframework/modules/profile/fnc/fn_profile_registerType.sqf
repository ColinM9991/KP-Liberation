/*
    File: fn_profile_registerType.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers a kind of profile on the server.

    Parameter(s):
        _type - Name of the type [STRING, defaults to ""]
        _definition - Code by name: "spawn" and "despawn", and when wanted "canSpawn", "isActive", "isAlive", "destroyed",
                      "getStrength", "takeLosses" and the value "persistent" [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_type", "", [""]],
    ["_definition", createHashMap, [createHashMap]]
];

if (_type isEqualTo "" || {!("spawn" in _definition)} || {!("despawn" in _definition)}) exitWith {
    [format ["Type %1 needs a name, spawn and despawn code", _type], "PROFILE"] call KPLIB_fnc_core_log;
};

GVAR(types) set [_type, _definition];
