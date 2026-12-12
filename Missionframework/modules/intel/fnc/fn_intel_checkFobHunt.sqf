/*
    File: fn_intel_checkFobHunt.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Killed handler of the objectives of the FOB hunt. Once none of them is left the enemy loses
        readiness and the mission ends.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (PGVAR(mission, MISSION_NONE) isNotEqualTo MISSION_FOB_HUNT) exitWith {};
if ((GVAR(missionObjects) findIf {alive _x}) > -1) exitWith {};

SVAR(missionObjects, []);

private _rewards = [["readinessScale", 1 - KPLIB_secondary_objective_impact]];

[KPLIB_fnc_intel_finishMission, ["lib_secondary_fob_destroyed", _rewards], FOB_HUNT_END_DELAY] call CBA_fnc_waitAndExecute;
