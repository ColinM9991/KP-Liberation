/*
    File: fn_enemy_registerOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers a kind of operation the enemy commander can plan.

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
