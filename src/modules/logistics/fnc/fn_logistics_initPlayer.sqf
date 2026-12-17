/*
    File: fn_logistics_initPlayer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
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
SVAR(vehicleMarkers, createHashMap);
SVAR(respawnMarkers, createHashMap);
SVAR(nextMarkerId, 0);

private _markedClasses = createHashMap;

{
    _markedClasses merge _x;
} forEach [KPLIB_b_light_classes, KPLIB_b_heavy_classes, KPLIB_b_air_classes, KPLIB_b_support_classes];

{
    _markedClasses deleteAt ([_x] call KPLIB_fnc_core_getConfigCase);
} forEach EMPTY_VEHICLE_MARKER_SKIP;

SVAR(markedVehicleClasses, _markedClasses);

if (KPLIB_param_mapMarkers) then {
    POTATO_MARKER setMarkerTextLocal "Potato 01";
} else {
    deleteMarkerLocal POTATO_MARKER;
};

[KPLIB_fnc_logistics_updateMarkers, MARKER_INTERVAL] call CBA_fnc_addPerFrameHandler;

player addEventHandler ["GetInMan", {
    params ["_player", "", "_vehicle"];

    [_player, _vehicle] call KPLIB_fnc_logistics_handleGetIn;
}];

[KPLIB_fnc_logistics_consumeFuel, FUEL_TICK_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (!KPLIB_ace) then {
    SVAR(resupplyRunning, false);

    ["vehicle", {
        params ["_unit", "_vehicle"];

        if (_vehicle isEqualTo _unit || {GVAR(resupplyRunning)}) exitWith {};

        SVAR(resupplyRunning, true);
        [KPLIB_fnc_logistics_resupply, RESUPPLY_INTERVAL] call CBA_fnc_addPerFrameHandler;
    }, true] call CBA_fnc_addPlayerEventHandler;
};
