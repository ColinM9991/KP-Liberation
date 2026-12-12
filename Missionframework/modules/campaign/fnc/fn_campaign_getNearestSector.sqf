/*
    File: fn_campaign_getNearestSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the nearest sector within a radius of a position.

    Parameter(s):
        _radius    - Radius to look in [NUMBER, defaults to 1000]
        _position  - Position to look from [POSITION, defaults to the position of the player]

    Returns:
        Marker of the nearest sector, "" when there is none [STRING]
*/

params [
    ["_radius", 1000, [0]],
    ["_position", getPos player, [[]], [2, 3]]
];

private _sectors = (KPLIB_sectors_all select {(markerPos _x) distance2D _position < _radius}) apply {
    [(markerPos _x) distance2D _position, _x]
};

if (_sectors isEqualTo []) exitWith {""};

_sectors sort true;

(_sectors select 0) select 1
