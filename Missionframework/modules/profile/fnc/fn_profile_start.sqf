/*
    File: fn_profile_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_loaded handler. Starts the state machine that moves, spawns and despawns the profiles, and the fights between virtual ones.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


SVAR(machine, [] call KPLIB_fnc_profile_createMachine);

[KPLIB_fnc_profile_fight, COMBAT_INTERVAL] call CBA_fnc_addPerFrameHandler;
