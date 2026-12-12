/*
    File: fn_core_getNearbyPlayers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets all alive players within a radius of a position.

    Parameter(s):
        _pos - Position to search around [ARRAY, defaults to [0, 0, 0]]
        _radius - Radius to search within [NUMBER, defaults to 100]

    Returns:
        Players [ARRAY of OBJECTs]
*/

params [
    ["_pos", [0, 0, 0], [[]], [2, 3]],
    ["_radius", 100, [0]]
];

(allPlayers - (entities "HeadlessClient_F")) select {alive _x && {(_x distance2D _pos) < _radius}}
