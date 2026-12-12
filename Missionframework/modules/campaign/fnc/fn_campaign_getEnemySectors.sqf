/*
    File: fn_campaign_getEnemySectors.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the sectors held by the enemy.

    Parameter(s):
        None

    Returns:
        Sector markers [ARRAY of STRINGs]
*/

#include "..\defines.hpp"

private _playerSectors = PGVAR(playerSectorSet, createHashMap);

KPLIB_sectors_all select {!(_x in _playerSectors)}
