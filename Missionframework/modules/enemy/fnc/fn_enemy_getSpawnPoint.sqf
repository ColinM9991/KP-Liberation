/*
    File: fn_enemy_getSpawnPoint.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds an enemy spawn point that is within a distance band of the player FOBs and sectors,
        close to a sector the enemy still holds and clear of player side units.

    Parameter(s):
        _min - Minimum distance to player FOBs, sectors and units [NUMBER, defaults to 2000]
        _max - Maximum distance to the nearest player FOB or sector [NUMBER, defaults to 20000]
        _nearest - Return the spawn point nearest to the players instead of a random one [BOOL, defaults to false]
        _position - Return the spawn point nearest to this position instead [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Spawn point marker, "" when none fits [STRING]
*/

#include "..\defines.hpp"

params [
    ["_min", 2000, [0]],
    ["_max", 20000, [0]],
    ["_nearest", false, [false]],
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _playerSectors = [] call KPLIB_fnc_campaign_getPlayerSectors;
private _playerPositions = ([] call KPLIB_fnc_fob_getFobs) + (_playerSectors apply {markerPos _x});
private _enemyPositions = (KPLIB_sectors_all - _playerSectors) apply {markerPos _x};
private _objective = GVAR(objectivePosition);
private _playerUnits = [KPLIB_side_player] call KPLIB_fnc_core_getSideUnits;
private _spawnPoints = [KPLIB_sectors_spawn - GVAR(reservedSpawnPoints), []] select (_playerPositions isEqualTo []);
private _candidates = [];

{
    private _spawn = markerPos _x;
    private _nearestDistance = selectMin (_playerPositions apply {_spawn distance2D _x});

    if (
        (_objective isEqualTo [] || {_spawn distance2D _objective >= SPAWN_POINT_OBJECTIVE_CLEARANCE})
        && {_nearestDistance < _max}
        && {_nearestDistance >= _min}
        && {(_enemyPositions inAreaArray [_spawn, SPAWN_POINT_ENEMY_SECTOR_RANGE, SPAWN_POINT_ENEMY_SECTOR_RANGE]) isNotEqualTo []}
        && {(_playerUnits inAreaArray [_spawn, _min, _min]) isEqualTo []}
    ) then {
        _candidates pushBack [_nearestDistance, _x];
    };
} forEach _spawnPoints;

if (_candidates isEqualTo []) exitWith {
    ["No opfor spawn point found", "WARNING"] call KPLIB_fnc_core_log;
    ""
};

if (_nearest) exitWith {
    _candidates sort true;
    (_candidates select 0) select 1
};

if (_position isNotEqualTo [0, 0, 0]) exitWith {
    private _byDistance = _candidates apply {[_position distance (markerPos (_x select 1)), _x select 1]};
    _byDistance sort true;
    (_byDistance select 0) select 1
};

(selectRandom _candidates) select 1
