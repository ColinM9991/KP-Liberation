/*
    File: fn_campaign_secureObjective.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_objectiveSecureRequested handler on the server. Secures a sector objective for the players.

    Parameter(s):
        _object - Objective [OBJECT, defaults to objNull]
        _player - Player who secured it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_object", objNull, [objNull]],
    ["_player", objNull, [objNull]]
];

if (
    !alive _object
    || {!(_object getVariable ["KPLIB_campaign_objective", false])}
    || {(_player distance _object) > OBJECTIVE_SERVER_RANGE}
) exitWith {};

(_object getVariable ["KPLIB_campaign_objectiveData", ["", ""]]) params ["_marker", "_area"];

private _sector = GVAR(sectorsByMarker) getOrDefault [_marker, locationNull];
private _objects = (_sector getVariable ["KPLIB_campaign_objectives", []]) - [_object];

_sector setVariable ["KPLIB_campaign_objectives", _objects];
deleteMarker _area;
deleteVehicle _object;

["KPLIB_campaign_event_objectiveSecured", [_marker, {alive _x} count _objects, name _player]] call CBA_fnc_globalEvent;
