/*
    File: fn_enemy_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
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
SVAR(orphanPatrols, [PATROL_PROFILE_TYPE] call KPLIB_fnc_profile_getProfiles);
[] call KPLIB_fnc_enemy_startPatrols;
[KPLIB_fnc_enemy_publishPatrols, SIGHTING_PUBLISH_INTERVAL] call CBA_fnc_addPerFrameHandler;
[KPLIB_fnc_enemy_updateKnowledge, KNOWLEDGE_INTERVAL] call CBA_fnc_addPerFrameHandler;
[KPLIB_fnc_enemy_updateGarrisons, GARRISON_UPDATE_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (KPLIB_param_aggressivity >= ATTACK_MIN_AGGRESSIVITY) then {
    [KPLIB_fnc_enemy_updateCommander, COMMANDER_INTERVAL] call CBA_fnc_addPerFrameHandler;
};
