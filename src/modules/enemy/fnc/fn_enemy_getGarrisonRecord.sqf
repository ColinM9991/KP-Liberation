/*
    File: fn_enemy_getGarrisonRecord.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the remaining strength of an enemy sector garrison, kept on the server.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        [strength factor, vehicle classnames, vehicles are known], or an empty array for a garrison at full strength [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]]
];

+(GVAR(garrisonRecords) getOrDefault [_marker, []])
