/*
    File: fn_campaign_registerObjective.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers a kind of sector objective on the server.

    Parameter(s):
        _kind - Name of the kind [STRING, defaults to ""]
        _definition - Values and code by name: "title", "description" and "create", and when wanted "taskType", "sectorTypes",
                      "weight", "outdoors", "canHold" and "isOpen" [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_kind", "", [""]],
    ["_definition", createHashMap, [createHashMap]]
];

if (!isServer) exitWith {};

if (_kind isEqualTo "" || {!("title" in _definition)} || {!("description" in _definition)} || {!("create" in _definition)}) exitWith {
    [format ["Objective %1 needs a name, a title, a description and create code", _kind], "CAMPAIGN"] call KPLIB_fnc_core_log;
};

GVAR(objectiveKinds) set [_kind, _definition];
