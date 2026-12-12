/*
    File: fn_intel_startCourier.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the courier intercept mission.

    Parameter(s):
        _spawn - Not used, the courier picks its own route [STRING, defaults to ""]

    Returns:
        Mission was set up [BOOL]
*/

#include "..\defines.hpp"

([] call KPLIB_fnc_intel_getRoute) params [["_origin", "", [""]], ["_destination", "", [""]]];

private _profile = [_origin, _destination] call KPLIB_fnc_enemy_createCourier;

if (isNull _profile) exitWith {false};

private _courier = [_profile, objNull, 0];

SVAR(courier, _courier);

[MISSION_COURIER, _origin, _destination, "STR_SECONDARY_COURIER_MARKER"] call KPLIB_fnc_intel_markRoute;

["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_COURIER_START", [markerText _origin, markerText _destination]]] call CBA_fnc_globalEvent;

[KPLIB_fnc_intel_updateCourier, COURIER_INTERVAL, [_profile, markerPos _destination]] call CBA_fnc_addPerFrameHandler;

true
