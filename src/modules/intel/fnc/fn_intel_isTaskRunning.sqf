/*
    File: fn_intel_isTaskRunning.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a secondary mission is running.

    Parameter(s):
        _name - Name of the mission [STRING, defaults to ""]

    Returns:
        The mission is running [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_name", MISSION_NONE, [""]]
];

_name in PGVAR(running, [])
