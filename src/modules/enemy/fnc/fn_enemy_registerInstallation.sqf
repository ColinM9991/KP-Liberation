/*
    File: fn_enemy_registerInstallation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers a kind of installation the enemy commander can set up near the front.

    Parameter(s):
        _kind - Name of the kind [STRING, defaults to ""]
        _definition - Values by name: "title", and when wanted "statics" as [preset variable, default class] pairs, "structure", "props" as
                      [class, distance, bearing, facing], "onRoad", "limit", "jamRange" and the code "update" [HASHMAP, defaults to an empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_kind", "", [""]],
    ["_definition", createHashMap, [createHashMap]]
];

if (_kind isEqualTo "" || {!("title" in _definition)}) exitWith {
    [format ["Installation %1 needs a name and a title", _kind], "ENEMY"] call KPLIB_fnc_core_log;
};

GVAR(installationKinds) set [_kind, _definition];
