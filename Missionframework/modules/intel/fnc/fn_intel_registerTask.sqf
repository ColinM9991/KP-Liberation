/*
    File: fn_intel_registerTask.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers a secondary mission the players can start from the missions dialog. Runs on every
        machine, because the dialog shows the registered missions. The definition holds:
        "title" and "briefing" - stringtable keys,
        "image" - picture shown with the briefing,
        "getCost" - code that returns the intel the mission costs,
        "start" - code that gets [spawn point marker] on the server and returns whether the mission started.

    Parameter(s):
        _name - Name of the mission [STRING, defaults to ""]
        _definition - Values and code by name [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_name", "", [""]],
    ["_definition", createHashMap, [createHashMap]]
];

private _missing = ["title", "briefing", "image", "getCost", "start"] select {!(_x in _definition)};

if (_name isEqualTo "" || {_missing isNotEqualTo []}) exitWith {
    [format ["Mission %1 is missing %2", _name, _missing], "INTEL"] call KPLIB_fnc_core_log;
};

GVAR(tasks) set [_name, _definition];
GVAR(taskOrder) pushBackUnique _name;
