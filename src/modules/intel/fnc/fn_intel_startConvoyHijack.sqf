/*
    File: fn_intel_startConvoyHijack.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the supply convoy raid: an enemy convoy drives between two sectors and the players have to stop it.

    Parameter(s):
        _spawn - Not used, the convoy picks its own route [STRING, defaults to ""]

    Returns:
        Mission was set up [BOOL]
*/

#include "..\defines.hpp"

if (((count (KPLIB_transportConfigMap getOrDefault [KPLIB_o_transportTruckAmmo, []])) - 2) <= 0) exitWith {
    ["Supply convoy mission needs an enemy ammo truck that can carry crates", "ERROR"] call KPLIB_fnc_core_log;
    false
};

([] call KPLIB_fnc_intel_getRoute) params [["_origin", "", [""]], ["_destination", "", [""]]];

private _profile = [_origin, _destination] call KPLIB_fnc_enemy_createConvoy;

if (isNull _profile) exitWith {false};

private _convoy = [_profile, false];

SVAR(convoy, _convoy);

[MISSION_CONVOY, _origin, _destination, "STR_SECONDARY_CSAT_CONVOY_WP"] call KPLIB_fnc_intel_markRoute;

private _marker = createMarker [CONVOY_MARKER, markerPos _origin];

_marker setMarkerTypeLocal "o_armor";
_marker setMarkerColorLocal KPLIB_color_enemyActive;
_marker setMarkerText (localize "STR_SECONDARY_CSAT_CONVOY");

["KPLIB_core_event_notificationRequested", ["lib_intel_convoy", [markerText _origin]]] call CBA_fnc_globalEvent;

[KPLIB_fnc_intel_updateConvoyHijack, CONVOY_INTERVAL, [_profile, markerPos _destination]] call CBA_fnc_addPerFrameHandler;

true
