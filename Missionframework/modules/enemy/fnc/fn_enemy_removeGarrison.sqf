/*
    File: fn_enemy_removeGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes the garrison this machine spawned for a sector.
        The garrison of a captured sector stays for a while, so the players can take prisoners and seize vehicles.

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

if (!isNil "_queue") then {
    _queue resize 0;
};

if (isNil "_units") exitWith {};

if (_captured) exitWith {
    [KPLIB_fnc_enemy_deleteGarrison, [_units, true], GARRISON_CAPTURED_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;
};

[_units, false] call KPLIB_fnc_enemy_deleteGarrison;
