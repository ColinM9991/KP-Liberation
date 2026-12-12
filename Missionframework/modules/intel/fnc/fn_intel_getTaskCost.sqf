/*
    File: fn_intel_getTaskCost.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the intel a secondary mission costs right now. A mission the players were offered by an intercept is free.

    Parameter(s):
        _name - Name of the mission [STRING, defaults to ""]

    Returns:
        Intel cost [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_name", MISSION_NONE, [""]]
];

if (CBA_missionTime < (PGVAR(offers, createHashMap) getOrDefault [_name, 0])) exitWith {0};

[] call ((GVAR(tasks) getOrDefault [_name, createHashMap]) getOrDefault ["getCost", {0}])
