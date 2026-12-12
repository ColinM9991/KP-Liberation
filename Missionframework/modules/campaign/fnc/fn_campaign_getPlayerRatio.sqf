/*
    File: fn_campaign_getPlayerRatio.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the share of player side units among all player and enemy units inside a sector.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Share between 0 and 1 [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _position = markerPos _sector;
private _range = [KPLIB_range_sectorCapture, KPLIB_range_sectorCapture * CAPITAL_CAPTURE_RADIUS_FACTOR] select ((KPLIB_sectors_types getOrDefault [_sector, ""]) isEqualTo "capital");
([_position, _range, [KPLIB_side_player, KPLIB_side_enemy]] call KPLIB_fnc_core_countUnitsBySide) params ["_players", "_enemies"];

if (_players + _enemies == 0) exitWith {
    [0, 1] select IS_PLAYER_SECTOR(_sector)
};

_players / (_players + _enemies)
