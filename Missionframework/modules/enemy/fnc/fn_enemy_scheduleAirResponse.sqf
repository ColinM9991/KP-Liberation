/*
    File: fn_enemy_scheduleAirResponse.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Schedules the next air response. After the attack interval, once the readiness is high and the
        enemy has suffered enough from armour or aircraft, planes go after a player in a tank or an
        aircraft.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (KPLIB_param_aggressivity < ATTACK_MIN_AGGRESSIVITY || {KPLIB_endgame isNotEqualTo 0}) exitWith {};

[{
    [{
        ([] call KPLIB_fnc_enemy_getWeights) params ["", "_armor", "_air"];

        PGVAR(readiness, 0) >= AIR_RESPONSE_READINESS && {_armor >= AIR_RESPONSE_WEIGHT || {_air >= AIR_RESPONSE_WEIGHT}}
    }, {
        ([] call KPLIB_fnc_enemy_getWeights) params ["", "_armor", "_air"];

        private _players = allPlayers - (entities "HeadlessClient_F");
        private _index = _players findIf {
            (_armor >= AIR_RESPONSE_WEIGHT && {(objectParent _x) isKindOf "Tank"})
            || {_air >= AIR_RESPONSE_WEIGHT && {(objectParent _x) isKindOf "Air"}}
        };

        if (_index > -1) then {
            [getPos (_players select _index)] call KPLIB_fnc_enemy_spawnAirWing;
        };

        [] call KPLIB_fnc_enemy_scheduleAirResponse;
    }] call CBA_fnc_waitUntilAndExecute;
}, [], [] call KPLIB_fnc_enemy_getAttackInterval] call CBA_fnc_waitAndExecute;
