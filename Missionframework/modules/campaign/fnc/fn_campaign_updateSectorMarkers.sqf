/*
    File: fn_campaign_updateSectorMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Colours the sector and vehicle unlock markers by who holds the sector.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _unlockMarkers = GVAR(unlockMarkers);

if (isNil "_unlockMarkers") exitWith {};

private _playerSectors = PGVAR(playerSectorSet, createHashMap);

{
    _x setMarkerColorLocal ([KPLIB_color_enemy, KPLIB_color_player] select (_x in _playerSectors));
} forEach KPLIB_sectors_all;

{
    _x params ["_marker", "_base"];

    _marker setMarkerColorLocal ([KPLIB_color_enemy, KPLIB_color_player] select (_base in _playerSectors));
} forEach _unlockMarkers;
