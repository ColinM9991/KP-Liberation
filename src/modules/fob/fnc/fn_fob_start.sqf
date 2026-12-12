/*
    File: fn_fob_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the state machine which watches the FOBs for attacks. Runs on the server once the save is loaded.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

SVAR(attackMachine, [] call KPLIB_fnc_fob_createAttackMachine);

[] call KPLIB_fnc_fob_startFirstFob;
