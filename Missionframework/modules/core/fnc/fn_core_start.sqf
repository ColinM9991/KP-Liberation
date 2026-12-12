/*
    File: fn_core_start.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        CBA_settingsInitialized handler. Starts the mission on this machine once the CBA settings are known.
        Clients wait for the server to finish first. Raises KPLIB_core_event_starting before the config
        and presets are read and KPLIB_core_event_started after, which is when the server loads the save.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (!isServer && {isNil "KPLIB_initServerDone"}) exitWith {
    [{!isNil "KPLIB_initServerDone"}, {[] call KPLIB_fnc_core_start;}] call CBA_fnc_waitUntilAndExecute;
};

["KPLIB_core_event_starting", []] call CBA_fnc_localEvent;

[] call KPLIB_fnc_core_loadConfig;
[] call KPLIB_fnc_core_logMissionInfo;

["KPLIB_core_event_started", []] call CBA_fnc_localEvent;

if (isServer) then {
    KPLIB_initServerDone = true;
    publicVariable "KPLIB_initServerDone";
};

if (hasInterface) exitWith {
    [{alive player}, {[] call KPLIB_fnc_core_startPlayer;}] call CBA_fnc_waitUntilAndExecute;
};

setViewDistance HEADLESS_VIEW_DISTANCE;

if (!isDedicated) then {
    [] call KPLIB_fnc_core_initFpsMarker;
};

[] call KPLIB_fnc_core_initRevive;

KPLIB_init = true;
