/*
    File: fn_civilian_spawnPatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the walkers or the car of a civilian traffic slot at a quiet town near the players
        and sends them on a round through the towns around. Without such a town the slot retries
        later.

    Parameter(s):
        _patrol - Traffic slot [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_patrol", locationNull, [locationNull]]
];

_patrol setVariable ["group", grpNull];
_patrol setVariable ["vehicle", objNull];
_patrol setVariable ["readyAt", CBA_missionTime + PATROL_REST_MIN + random PATROL_REST_RANDOM];

private _towns = KPLIB_sectors_capital + KPLIB_sectors_city + KPLIB_sectors_factory;
private _origins = (_towns - ([] call KPLIB_fnc_campaign_getActiveSectors)) select {
    ([markerPos _x, PATROL_SPAWN_CLEARANCE, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount) == 0
    && {([markerPos _x, PATROL_SPAWN_PLAYER_RANGE] call KPLIB_fnc_core_getNearbyPlayers) isNotEqualTo []}
};

if (_origins isEqualTo []) exitWith {};

private _center = markerPos (selectRandom _origins);
private _group = grpNull;
private _vehicle = objNull;

if ((random 100) < PATROL_WALKER_CHANCE) then {
    _group = createGroup [KPLIB_side_civilian, true];

    for "_member" from 1 to (1 + floor (random 2)) do {
        [selectRandom KPLIB_c_units, _center, _group, "PRIVATE", 0.5] call KPLIB_fnc_core_createManagedUnit;
    };
} else {
    private _road = [_center getPos [random 100, random 360], PATROL_ROAD_RADIUS, []] call BIS_fnc_nearestRoad;

    if (isNull _road) exitWith {};

    private _position = getPos _road;

    _group = createGroup [KPLIB_side_civilian, true];
    _vehicle = (selectRandom KPLIB_c_vehicles) createVehicle _position;
    _vehicle setPos _position;

    private _driver = [selectRandom KPLIB_c_units, _position, _group, "PRIVATE", 0.5] call KPLIB_fnc_core_createManagedUnit;

    _driver moveInDriver _vehicle;
    _driver disableAI "FSM";
    _driver disableAI "AUTOCOMBAT";

    _vehicle addEventHandler ["HandleDamage", KPLIB_fnc_civilian_handlePatrolDamage];
};

if (isNull _group) exitWith {};

{
    _x addEventHandler ["HandleDamage", KPLIB_fnc_civilian_handlePatrolDamage];
} forEach (units _group);

private _start = getPos (leader _group);
private _route = (_towns select {
    _start distance (markerPos _x) < PATROL_SECTOR_RANGE
    && {([markerPos _x, PATROL_PLAYER_RANGE] call KPLIB_fnc_core_getNearbyPlayers) isNotEqualTo []}
}) call BIS_fnc_arrayShuffle;

[_group] call KPLIB_fnc_core_resetWaypoints;

{
    private _road = [(markerPos _x) getPos [random 100, random 360], PATROL_ROAD_RADIUS, []] call BIS_fnc_nearestRoad;
    private _settings = ["LIMITED", "SAFE", "BLUE", 100];

    if (isNull _road) then {
        [_group, markerPos _x, 100, ["MOVE"], _settings] call KPLIB_fnc_core_addWaypoints;
    } else {
        [_group, getPos _road, 0, ["MOVE"], _settings] call KPLIB_fnc_core_addWaypoints;
    };
} forEach _route;

[_group, _start, 100, ["CYCLE"]] call KPLIB_fnc_core_addWaypoints;

_patrol setVariable ["group", _group];
_patrol setVariable ["vehicle", _vehicle];

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

if (!isNull _headlessClient) then {
    _group setGroupOwner (owner _headlessClient);
};
