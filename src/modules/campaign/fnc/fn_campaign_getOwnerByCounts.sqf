/*
    File: fn_campaign_getOwnerByCounts.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the side that holds an area from the number of player and enemy units in it.

    Parameter(s):
        _players - Player side units in the area [NUMBER, defaults to 0]
        _enemies - Enemy side units in the area [NUMBER, defaults to 0]

    Returns:
        Player side, enemy side, civilian side when nearly empty or resistance side when contested [SIDE]
*/

#include "..\defines.hpp"

params [
    ["_players", 0, [0]],
    ["_enemies", 0, [0]]
];

private _ratio = [0, _players / ((_players + _enemies) max 1)] select (_players + _enemies > 0);

if (_players > 0 && {(_enemies <= CAPTURE_MAX_ENEMIES && {_ratio > CAPTURE_RATIO_MIN}) || {_ratio > CAPTURE_RATIO}}) exitWith {KPLIB_side_player};
if (_players == 0 && {_enemies > CAPTURE_MAX_ENEMIES}) exitWith {KPLIB_side_enemy};
if (_players == 0) exitWith {KPLIB_side_civilian};

KPLIB_side_resistance
