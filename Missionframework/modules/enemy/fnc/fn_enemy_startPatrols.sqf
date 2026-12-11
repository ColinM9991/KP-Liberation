/*
    File: fn_enemy_startPatrols.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the patrol slots and their state machine. Each slot sends out one infantry or
        vehicle patrol at a time once the enemy readiness has reached the level of the slot.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _vehicleLevels = [20, 40, 50, 65, 80, 95];
private _infantryLevels = [15, 35, 45, 60, 70, 85];

if (KPLIB_param_unitcap < 0.9) then {
    _vehicleLevels = [20, 45, 90];
    _infantryLevels = [15, 40, 80];
};
if (KPLIB_param_unitcap > 1.3) then {
    _vehicleLevels = [15, 25, 40, 65, 75, 85, 95];
    _infantryLevels = [10, 20, 35, 55, 70, 80, 90];
};
if (worldName == PATROL_NO_VEHICLE_WORLD) then {
    _vehicleLevels = [];
};

private _patrols = [];

{
    _x params ["_levels", "_infantry"];

    {
        private _patrol = [] call CBA_fnc_createNamespace;

        _patrol setVariable ["readiness", _x];
        _patrol setVariable ["infantry", _infantry];
        _patrol setVariable ["group", grpNull];
        _patrol setVariable ["readyAt", CBA_missionTime + random PATROL_START_DELAY];

        _patrols pushBack _patrol;
    } forEach _levels;
} forEach [[_vehicleLevels, false], [_infantryLevels, true]];

SVAR(patrols, _patrols);
SVAR(patrolMachine, [] call KPLIB_fnc_enemy_createPatrolMachine);
