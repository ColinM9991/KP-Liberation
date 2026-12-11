/*
    File: fn_campaign_getPlayerRatio.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the share of player side units among all player and enemy units inside a sector.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Share between 0 and 1 [NUMBER]
*/

params [
    ["_sector", "", [""]]
];

private _position = markerPos _sector;
private _range = [KPLIB_range_sectorCapture, KPLIB_range_sectorCapture * 1.4] select (_sector in KPLIB_sectors_capital);
private _enemies = [_position, _range, KPLIB_side_enemy] call KPLIB_fnc_core_getUnitsCount;
private _players = [_position, _range, KPLIB_side_player] call KPLIB_fnc_core_getUnitsCount;

if (_players + _enemies == 0) exitWith {
    [0, 1] select (_sector in ([] call KPLIB_fnc_campaign_getPlayerSectors))
};

_players / (_players + _enemies)
