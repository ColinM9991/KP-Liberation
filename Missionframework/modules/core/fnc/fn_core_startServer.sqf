/*
    File: fn_core_startServer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_loaded handler. Starts the server work that belongs to no other module:
        time, fog and weather, the fps marker, the empty group cleanup, the restart timer and the
        performance log. Removes AI units left around the respawn point.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[] call KPLIB_fnc_core_startEnvironment;
[] call KPLIB_fnc_core_initFpsMarker;
[] call KPLIB_fnc_core_initGroupCleanup;

{
    deleteVehicle _x;
} forEach (allUnits select {!isPlayer _x && {_x distance (markerPos KPLIB_respawn_marker) < RESPAWN_CLEAR_RADIUS}});

if (isDedicated && {KPLIB_param_restart > 0}) then {
    [] call KPLIB_fnc_core_startRestartTimer;
};

[KPLIB_fnc_core_logPerformance, [DIAGNOSTICS_INTERVAL_CLIENT, DIAGNOSTICS_INTERVAL_SERVER] select isDedicated] call CBA_fnc_addPerFrameHandler;
