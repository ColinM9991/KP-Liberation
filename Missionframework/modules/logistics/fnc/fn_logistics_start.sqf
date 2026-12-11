/*
    File: fn_logistics_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the convoy updates on the server once the save is loaded, if logistic convoys are
        enabled.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (!KPLIB_param_logistic) exitWith {};

[KPLIB_fnc_logistics_updateConvoys, CONVOY_TICK_INTERVAL] call CBA_fnc_addPerFrameHandler;

["Convoy updates started", "LOGISTIC"] call KPLIB_fnc_core_log;
