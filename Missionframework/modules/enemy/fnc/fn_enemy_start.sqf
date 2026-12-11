/*
    File: fn_enemy_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_loaded handler. Starts the recurring work of the enemy: readiness over
        time, random battlegroups and the air response.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[] call KPLIB_fnc_enemy_updateReadiness;
[] call KPLIB_fnc_enemy_startPatrols;

if (KPLIB_param_aggressivity > ATTACK_MIN_AGGRESSIVITY) then {
    [KPLIB_fnc_enemy_scheduleBattlegroup, [], BATTLEGROUP_FIRST_DELAY / KPLIB_param_aggressivity] call CBA_fnc_waitAndExecute;
};

if (KPLIB_param_aggressivity >= ATTACK_MIN_AGGRESSIVITY) then {
    [KPLIB_fnc_enemy_scheduleAirResponse, [], AIR_RESPONSE_FIRST_DELAY] call CBA_fnc_waitAndExecute;
};
