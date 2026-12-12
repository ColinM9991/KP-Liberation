/*
    File: fn_enemy_removeGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes the garrison this machine spawned for a sector and reports what is left of it to the server.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]
        _captured - True if the players captured the sector [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_captured", false, [false]]
];

private _units = GVAR(garrisons) deleteAt _marker;
private _queue = GVAR(garrisonQueues) deleteAt _marker;
private _plan = GVAR(garrisonPlans) deleteAt _marker;

if (!_captured && {!isNil "_units"} && {!isNil "_queue"} && {!isNil "_plan"}) then {
    [_marker, _units, _queue, _plan] call KPLIB_fnc_enemy_reportGarrison;
};

if (!isNil "_queue") then {
    _queue resize 0;
};

if (isNil "_units") exitWith {};

if (_captured) exitWith {
    [KPLIB_fnc_enemy_deleteGarrison, [_units, true], GARRISON_CAPTURED_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;
};

[_units, false] call KPLIB_fnc_enemy_deleteGarrison;
