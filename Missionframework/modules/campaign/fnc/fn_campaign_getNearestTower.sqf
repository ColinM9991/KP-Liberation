/*
    File: fn_campaign_getNearestTower.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finds the nearest radio tower sector held by the given side within a radius.

    Parameter(s):
        _position - Position to search from [ARRAY, defaults to [0, 0, 0]]
        _side - Side that has to hold the tower [SIDE, defaults to KPLIB_side_enemy]
        _radius - Search radius in metres [NUMBER, defaults to 1000]

    Returns:
        Marker of the tower sector, "" if there is none [STRING]
*/

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_side", KPLIB_side_enemy, [sideEmpty]],
    ["_radius", 1000, [0]]
];

private _playerSectors = [] call KPLIB_fnc_campaign_getPlayerSectors;
private _heldByPlayer = _side isNotEqualTo KPLIB_side_enemy;

private _towers = (KPLIB_sectors_tower select {(_x in _playerSectors) isEqualTo _heldByPlayer}) apply {[(markerPos _x) distance2D _position, _x]};
_towers = _towers select {(_x select 0) <= _radius};

if (_towers isEqualTo []) exitWith {""};

_towers sort true;

(_towers select 0) select 1
