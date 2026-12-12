/*
    File: fn_campaign_isPlayerSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks whether a sector is held by the players.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        True when the players hold the sector [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]]
];

IS_PLAYER_SECTOR(_marker)
