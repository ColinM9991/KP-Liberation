/*
    File: fn_logistics_initPlayer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up the local player's logistics: the state of the vehicles they use, fuel consumption and
        field resupply.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

SVAR(fuelVehicles, []);
SVAR(rearmTicker, 0);
SVAR(resupplyShown, false);

player addEventHandler ["GetInMan", {
    params ["_player", "", "_vehicle"];

    [_player, _vehicle] call KPLIB_fnc_logistics_handleGetIn;
}];

[KPLIB_fnc_logistics_consumeFuel, FUEL_TICK_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (!KPLIB_ace) then {
    [KPLIB_fnc_logistics_resupply, RESUPPLY_INTERVAL] call CBA_fnc_addPerFrameHandler;
};
