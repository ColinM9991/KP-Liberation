/*
    File: fn_civilian_retirePatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes what is left of the traffic of a slot once no player is around and lets the slot rest.

    Parameter(s):
        _patrol - Traffic slot [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_patrol", locationNull, [locationNull]]
];

private _group = _patrol getVariable ["group", grpNull];
private _vehicle = _patrol getVariable ["vehicle", objNull];

if (
    (units _group) isNotEqualTo []
    && {([getPos (leader _group), PATROL_PLAYER_RANGE] call KPLIB_fnc_core_getNearbyPlayers) isEqualTo []}
) then {
    if (((crew _vehicle) findIf {alive _x && {side (group _x) == KPLIB_side_player}}) == -1) then {
        deleteVehicle _vehicle;
    };

    {
        deleteVehicle _x;
    } forEach (units _group);
};

_patrol setVariable ["group", grpNull];
_patrol setVariable ["vehicle", objNull];
_patrol setVariable ["readyAt", CBA_missionTime + PATROL_REST_MIN + random PATROL_REST_RANDOM];
