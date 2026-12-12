/*
    File: fn_enemy_watchGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_garrisonSpawned handler on the server. Starts watching a garrison for reinforcements.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]]
];

if (([_marker] call KPLIB_fnc_campaign_getSectorType) isEqualTo "tower") exitWith {};
if (([] call KPLIB_fnc_enemy_getReadiness) <= REINFORCEMENT_MIN_READINESS) exitWith {};

private _request = [] call CBA_fnc_createNamespace;

_request setVariable ["marker", _marker];
_request setVariable ["garrison", [markerPos _marker, KPLIB_range_sectorCapture, KPLIB_side_enemy] call KPLIB_fnc_core_getUnitsCount];

GVAR(reinforcementRequests) pushBack _request;

if (isNil {GVAR(reinforcementMachine)}) then {
    SVAR(reinforcementMachine, [] call KPLIB_fnc_enemy_createReinforcementMachine);
};
