/*
    File: fn_campaign_isVictory.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if the players meet the victory condition chosen in the settings.

    Parameter(s):
        None

    Returns:
        True if the campaign is won [BOOL]
*/

#include "..\defines.hpp"

private _playerSectors = PGVAR(playerSectorSet, createHashMap);
private _capitalsHeld = (KPLIB_sectors_capital findIf {!(_x in _playerSectors)}) isEqualTo -1;
private _otherSectorsHeld = {(KPLIB_sectors_types get _x) isNotEqualTo "capital"} count (keys _playerSectors);
private _otherSectors = (count KPLIB_sectors_all) - (count KPLIB_sectors_capital);

switch (KPLIB_param_victoryCondition) do {
    case VICTORY_CAPITALS_AND_MILITARY: {
        _capitalsHeld && {(KPLIB_sectors_military findIf {!(_x in _playerSectors)}) isEqualTo -1}
    };
    case VICTORY_CAPITALS_AND_60_PERCENT: {_capitalsHeld && {_otherSectorsHeld >= _otherSectors * 0.6}};
    case VICTORY_CAPITALS_AND_80_PERCENT: {_capitalsHeld && {_otherSectorsHeld >= _otherSectors * 0.8}};
    case VICTORY_ALL_SECTORS: {count _playerSectors isEqualTo count KPLIB_sectors_all};
    default {_capitalsHeld};
}
