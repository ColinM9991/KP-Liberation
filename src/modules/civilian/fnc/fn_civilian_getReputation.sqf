/*
    File: fn_civilian_getReputation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the civilian reputation of the players, overall or of one town.

    Parameter(s):
        _town - Sector marker of the town [STRING, defaults to ""]

    Returns:
        Reputation [NUMBER]
*/

#include "..\defines.hpp"


params [
    ["_town", "", [""]]
];

private _reputation = PGVAR(reputation, 0);

if (_town isEqualTo "") exitWith {_reputation};

private _local = (GVAR(townReputation) getOrDefault [_town, 0]) + (GVAR(civilAffairs) getOrDefault [_town, 0]);

REPUTATION_MIN max ((_reputation + _local) min REPUTATION_MAX)
