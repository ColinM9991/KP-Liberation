/*
    File: fn_hud_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up the hud module: the overlay that shows a player the resources of their FOB, the state
        of the campaign, the nearest sector and the running attack. It reads from every other module,
        so it is the last module in the call order.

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
