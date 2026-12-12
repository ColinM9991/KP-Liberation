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

private _players = [_position, _radius, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount;
private _enemies = [_position, _radius, KPLIB_side_enemy] call KPLIB_fnc_core_getUnitsCount;
private _ratio = [0, _players / ((_players + _enemies) max 1)] select (_players + _enemies > 0);

if (_players > 0 && {(_enemies <= CAPTURE_MAX_ENEMIES && {_ratio > CAPTURE_RATIO_MIN}) || {_ratio > CAPTURE_RATIO}}) exitWith {KPLIB_side_player};
if (_players == 0 && {_enemies > CAPTURE_MAX_ENEMIES}) exitWith {KPLIB_side_enemy};
if (_players == 0) exitWith {KPLIB_side_civilian};

KPLIB_side_resistance
