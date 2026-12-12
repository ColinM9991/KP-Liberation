/*
    File: fn_enemy_getCheckpointPosition.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns a road position in front of the enemy sector near a position that is closest to the players.

    Parameter(s):
        _origin - Position to search around [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Road position, [] when there is none [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_origin", [0, 0, 0], [[]], [2, 3]]
];

private _playerSectors = ([] call KPLIB_fnc_campaign_getPlayerSectors) apply {markerPos _x};

if (_playerSectors isEqualTo []) exitWith {[]};

private _candidates = (([] call KPLIB_fnc_campaign_getEnemySectors) select {
    _origin distance2D (markerPos _x) < JOB_RANGE
}) apply {
    private _sector = markerPos _x;
    private _distances = _playerSectors apply {_x distance2D _sector};
    private _closest = selectMin _distances;

    [_closest, _sector, _playerSectors select (_distances find _closest)]
};

if (_candidates isEqualTo []) exitWith {[]};

_candidates sort true;

(_candidates select 0) params ["", "_sector", "_front"];

private _point = _sector getPos [JOB_CHECKPOINT_OFFSET, _sector getDir _front];
private _roads = _point nearRoads JOB_CHECKPOINT_ROAD_RANGE;

if (_roads isEqualTo []) exitWith {[]};

private _distances = _roads apply {_x distance2D _point};
private _position = getPosATL (_roads select (_distances find (selectMin _distances)));

[_position select 0, _position select 1, 0]
