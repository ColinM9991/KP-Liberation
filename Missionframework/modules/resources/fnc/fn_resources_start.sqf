/*
    File: fn_resources_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_loaded handler. Assigns a random facility to every factory on a fresh campaign and starts the recurring
        resource, unit count and production updates on the server.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (PGVAR(productionMarkers, []) isEqualTo []) then {
    private _markers = KPLIB_sectors_factory apply {
        [_x] + (selectRandom [[true, false, false], [false, true, false], [false, false, true]]) + [markerText _x]
    };

    PSVAR(productionMarkers, _markers);
};

[] call KPLIB_fnc_resources_update;
[] call KPLIB_fnc_resources_updateCounts;
[] call KPLIB_fnc_resources_updateProduction;

[{[] call KPLIB_fnc_resources_update;}, UPDATE_INTERVAL] call CBA_fnc_addPerFrameHandler;
[{[] call KPLIB_fnc_resources_updateCounts;}, COUNT_INTERVAL] call CBA_fnc_addPerFrameHandler;
[{[true] call KPLIB_fnc_resources_updateProduction;}, PRODUCTION_TICK_INTERVAL] call CBA_fnc_addPerFrameHandler;

["KPLIB_resources_event_productionChanged", []] call CBA_fnc_globalEvent;
["Resource management started", "RESOURCES"] call KPLIB_fnc_core_log;
