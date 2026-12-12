/*
    File: fn_civilian_isSectorHot.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether what was placed for a sector still has a purpose: the sector is still active,
        or, for an ambush, players are still in the ambushed sector.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]
        _ambush - Placed for an ambush in a player sector [BOOL, defaults to false]
        _createdAt - Mission time it was placed at [NUMBER, defaults to 0]

    Returns:
        Still has a purpose [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_ambush", false, [false]],
    ["_createdAt", 0, [0]]
];

if (!_ambush) exitWith {
    _sector in ([] call KPLIB_fnc_campaign_getActiveSectors)
};

CBA_missionTime < _createdAt + AMBUSH_GRACE_TIME || {_sector in PGVAR(ambushSectors, [])}
