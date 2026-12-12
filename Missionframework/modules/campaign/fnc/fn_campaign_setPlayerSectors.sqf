/*
    File: fn_campaign_setPlayerSectors.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Publishes the sectors held by the players.

    Parameter(s):
        _sectors - Sector markers [ARRAY of STRINGs, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sectors", [], [[]]]
];

private _sectorSet = createHashMapFromArray (_sectors apply {[_x, true]});

PSVAR(playerSectors, _sectors);
PSVAR(playerSectorSet, _sectorSet);
