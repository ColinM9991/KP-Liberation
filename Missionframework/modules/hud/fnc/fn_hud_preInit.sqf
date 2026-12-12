/*
    File: fn_hud_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up the hud module.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (!hasInterface) exitWith {};

KPLIB_hudLogic = createHashMap;

SVAR(ticks, 0);
SVAR(overloadHintShown, false);
SVAR(attackPosition, []);
SVAR(attackName, "");

["KPLIB_core_event_playerReady", {[] call KPLIB_fnc_hud_start;}] call CBA_fnc_addEventHandler;

["Module initialized", "HUD"] call KPLIB_fnc_core_log;
