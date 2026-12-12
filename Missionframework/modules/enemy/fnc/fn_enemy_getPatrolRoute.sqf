/*
    File: fn_enemy_getPatrolRoute.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the route of a virtual patrol: to the sector that called for reinforcements when there is
        one, otherwise around the enemy sectors near a position and back.

    Parameter(s):
        _origin - Position the patrol starts from [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Positions of the route [ARRAY of ARRAYs]
*/

#include "..\defines.hpp"


params [
    ["_origin", [0, 0, 0], [[]], [2, 3]]
];

private _target = GVAR(reinforcementTarget);

if (_target isNotEqualTo "") exitWith {[markerPos _target]};

private _sectors = (KPLIB_sectors_all - ([] call KPLIB_fnc_campaign_getPlayerSectors)) select {
    _origin distance2D (markerPos _x) < PATROL_SECTOR_RANGE
};

(_sectors apply {markerPos _x}) + [_origin]
