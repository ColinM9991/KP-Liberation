/*
    File: fn_campaign_loseSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Hands a sector back to the enemy, announces it and saves.

    Parameter(s):
        _sector - Sector namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", locationNull, [locationNull]]
];

private _marker = SECTOR_MARKER(_sector);
private _playerSectors = PGVAR(playerSectors, []) - [_marker];

[_playerSectors] call KPLIB_fnc_campaign_setPlayerSectors;
[_marker, [], []] call KPLIB_fnc_campaign_setPlayerGarrison;
["stats_sectors_lost"] call KPLIB_fnc_campaign_addStat;
["STR_JOURNAL_SECTOR_LOST", [markerText _marker]] call KPLIB_fnc_campaign_addJournalEntry;

["KPLIB_campaign_event_sectorLost", [_marker]] call CBA_fnc_globalEvent;

[] call KPLIB_fnc_persistence_save;
