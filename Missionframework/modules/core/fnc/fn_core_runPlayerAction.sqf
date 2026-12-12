/*
    File: fn_core_runPlayerAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs a registered player action when its condition holds, as the key bindings do.

    Parameter(s):
        _id - Unique name of the action [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_id", "", [""]]
];

(GVAR(playerActions) getOrDefault [_id, []]) params [["_code", {}, [{}]], ["_arguments", []], ["_condition", {false}, [{}]]];

if (!alive player || {dialog} || {!([player] call _condition)}) exitWith {};

[player, player, -1, _arguments] call _code;
