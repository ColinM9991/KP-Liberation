/*
    File: fn_enemy_getAirStrikeOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the definition of the air strike operation: an air wing against players the enemy saw in tanks or aircraft.

    Parameter(s):
        None

    Returns:
        Operation definition [HASHMAP]
*/

#include "..\defines.hpp"


createHashMapFromArray [
    ["cost", AIR_STRIKE_COST],
    ["journal", "STR_JOURNAL_AIR_STRIKE"],
    ["getPreparation", {AIR_STRIKE_PREPARATION}],
    ["getTargets", {
        if (
            ([] call KPLIB_fnc_enemy_getReadiness) < AIR_RESPONSE_READINESS
            || {!([] call KPLIB_fnc_core_isFlyingWeather)}
        ) exitWith {[]};

        ([] call KPLIB_fnc_enemy_getWeights) params ["", "_armor", "_air"];

        (allPlayers - (entities "HeadlessClient_F")) select {
            alive _x
            && {[getPosATL _x, KNOWLEDGE_STRIKE_RANGE] call KPLIB_fnc_enemy_isSighted}
            && {
                (_armor >= AIR_RESPONSE_WEIGHT && {(objectParent _x) isKindOf "Tank"})
                || {_air >= AIR_RESPONSE_WEIGHT && {(objectParent _x) isKindOf "Air"}}
            }
        }
    }],
    ["getScore", {
        params [["_player", objNull, [objNull]]];

        [0, 1 + random 1] select (alive _player)
    }],
    ["launch", {
        params [["_player", objNull, [objNull]]];

        if (!alive _player) exitWith {false};

        [getPosATL _player] call KPLIB_fnc_enemy_spawnAirWing;

        true
    }]
]
