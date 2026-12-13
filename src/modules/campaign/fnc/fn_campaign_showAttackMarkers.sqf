/*
    File: fn_campaign_showAttackMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the map markers of attacked player sectors.

    Parameter(s):
        _attacks - Attacks as [sector marker, end time] pairs [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_attacks", [], [[]]]
];

[ATTACK_MARKER_PREFIX, _attacks apply {[markerPos (_x select 0), _x select 1]}] call KPLIB_fnc_core_showAttackMarkers;
