/*
    File: fn_campaign_getAreaOwner.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the side that holds an area, judged by the units of the player and enemy side in it.

    Parameter(s):
        _position  - Center of the area [POSITION, defaults to [0, 0, 0]]
        _radius    - Radius of the area [NUMBER, defaults to KPLIB_range_sectorCapture]

    Returns:
        Player side, enemy side, civilian side when nearly empty or resistance side when contested [SIDE]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_radius", KPLIB_range_sectorCapture, [0]]
];

([_position, _radius, [KPLIB_side_player, KPLIB_side_enemy]] call KPLIB_fnc_core_countUnitsBySide) call KPLIB_fnc_campaign_getOwnerByCounts
