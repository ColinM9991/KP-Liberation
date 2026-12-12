/*
    File: fn_campaign_getPlayerGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the units the players left to hold a sector.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        [infantry classnames, vehicle classnames] [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]]
];

private _garrisons = PGVAR(playerGarrisons, []);
private _index = _garrisons findIf {(_x select 0) isEqualTo _marker};

if (_index isEqualTo -1) exitWith {[[], []]};

(_garrisons select _index) params ["", "_infantry", "_vehicles"];

[+_infantry, +_vehicles]
