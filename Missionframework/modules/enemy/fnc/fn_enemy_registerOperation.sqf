/*
    File: fn_enemy_registerOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers a kind of operation the enemy commander can plan. The definition holds:
        "cost" - strength points the operation takes from the budget [NUMBER],
        "getPreparation" - code that returns the seconds between planning and launch,
        "getTargets" - code that returns what the operation could be run against now,
        "getScore" - code that gets [target] and returns how much the commander wants it, 0 or less when it is not possible,
        "launch" - code that gets [target] and returns whether the operation started.

    Parameter(s):
        _type - Name of the operation [STRING, defaults to ""]
        _definition - Values and code by name [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_type", "", [""]],
    ["_definition", createHashMap, [createHashMap]]
];

private _missing = ["cost", "getPreparation", "getTargets", "getScore", "launch"] select {!(_x in _definition)};

if (_type isEqualTo "" || {_missing isNotEqualTo []}) exitWith {
    [format ["Operation %1 is missing %2", _type, _missing], "ENEMY"] call KPLIB_fnc_core_log;
};

GVAR(operations) set [_type, _definition];
