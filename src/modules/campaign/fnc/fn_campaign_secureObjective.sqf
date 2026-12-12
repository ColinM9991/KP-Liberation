/*
    File: fn_campaign_secureObjective.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_objectiveSecureRequested handler on the server. Secures a sector objective for the players with the hold action.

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

[_object, name _player] call KPLIB_fnc_campaign_completeObjective;

deleteVehicle _object;
