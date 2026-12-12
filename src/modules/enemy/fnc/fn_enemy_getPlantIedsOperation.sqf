/*
    File: fn_enemy_getPlantIedsOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the plant IEDs operation, with which the commander mines the roads where players were seen.

    Parameter(s):
        None

    Returns:
        Operation definition for KPLIB_fnc_enemy_registerOperation [HASHMAP]
*/

#include "..\defines.hpp"

createHashMapFromArray [
    ["cost", PLANT_IEDS_COST],
    ["getPreparation", {PLANT_IEDS_PREPARATION}],
    ["getTargets", {
        if (KPLIB_param_iedDensity isEqualTo 0) exitWith {[]};

        ((values GVAR(sightings)) apply {[_x select 1]}) select {((_x select 0) nearRoads PLANT_IEDS_ROAD_RANGE) isNotEqualTo []}
    }],
    ["getScore", {PLANT_IEDS_SCORE * (1 + random 1)}],
    ["launch", {
        params [["_target", [], [[]]]];

        ["KPLIB_enemy_event_iedsPlanted", [_target param [0, [0, 0, 0]]]] call CBA_fnc_localEvent;

        true
    }]
]
