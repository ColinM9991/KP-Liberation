/*
    File: fn_campaign_captureSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Hands a sector over to the players, announces it and schedules the victory check and a save.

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
private _playerSectors = (PGVAR(playerSectors, []) - [_marker]) + [_marker];

[_playerSectors] call KPLIB_fnc_campaign_setPlayerSectors;
["stats_sectors_liberated"] call KPLIB_fnc_campaign_addStat;
["STR_JOURNAL_SECTOR_CAPTURED", [markerText _marker]] call KPLIB_fnc_campaign_addJournalEntry;

["KPLIB_campaign_event_sectorCaptured", [_marker]] call CBA_fnc_globalEvent;

[KPLIB_fnc_campaign_checkVictory, [], VICTORY_CHECK_DELAY] call CBA_fnc_waitAndExecute;
[KPLIB_fnc_persistence_save, [], SAVE_DELAY] call CBA_fnc_waitAndExecute;
