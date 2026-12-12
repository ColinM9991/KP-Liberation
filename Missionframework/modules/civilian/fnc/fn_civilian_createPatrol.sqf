/*
    File: fn_civilian_createPatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates the walkers or the car of a civilian traffic slot as a profile at a quiet town near the
        players. The traffic travels between the towns around it as data and spawns when players come close.

    Parameter(s):
        _patrol - Traffic slot [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_patrol", locationNull, [locationNull]]
];

_patrol setVariable ["profile", locationNull];
_patrol setVariable ["readyAt", CBA_missionTime + PATROL_REST_MIN + random PATROL_REST_RANDOM];

private _towns = KPLIB_sectors_capital + KPLIB_sectors_city + KPLIB_sectors_factory;
private _origins = (_towns - ([] call KPLIB_fnc_campaign_getActiveSectors)) select {
    ([markerPos _x, PATROL_SPAWN_CLEARANCE, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount) == 0
    && {([markerPos _x, PATROL_SPAWN_PLAYER_RANGE] call KPLIB_fnc_core_getNearbyPlayers) isNotEqualTo []}
};

if (_origins isEqualTo []) exitWith {};

private _getRoadPosition = {
    params ["_center"];

    private _road = [_center getPos [random 100, random 360], PATROL_ROAD_RADIUS, []] call BIS_fnc_nearestRoad;

    [getPos _road, _center] select (isNull _road)
};

private _position = markerPos (selectRandom _origins);
private _data = createHashMap;
private _speed = PATROL_SPEED_WALKER;
private _units = [selectRandom KPLIB_c_units];

if ((random 100) < PATROL_WALKER_CHANCE) then {
    if ((random 2) >= 1) then {
        _units pushBack (selectRandom KPLIB_c_units);
    };
} else {
    _position = [_position] call _getRoadPosition;
    _speed = PATROL_SPEED_CAR;
    _data set ["vehicle", selectRandom KPLIB_c_vehicles];
};

_data set ["units", _units];

private _stops = (_towns select {
    _position distance2D (markerPos _x) < PATROL_SECTOR_RANGE
    && {([markerPos _x, PATROL_PLAYER_RANGE] call KPLIB_fnc_core_getNearbyPlayers) isNotEqualTo []}
}) call BIS_fnc_arrayShuffle;
private _route = (_stops apply {[markerPos _x] call _getRoadPosition}) + [_position];

_patrol setVariable ["profile", [PATROL_PROFILE_TYPE, KPLIB_side_civilian, _position, _route, _speed, _data] call KPLIB_fnc_profile_create];
