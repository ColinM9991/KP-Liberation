/*
    File: fn_campaign_setPlayerGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Replaces the units the players left to hold a sector and shares the change with every machine.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]
        _infantry - Infantry classnames [ARRAY, defaults to []]
        _vehicles - Vehicle classnames [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_infantry", [], [[]]],
    ["_vehicles", [], [[]]]
];

if (!isServer || {_marker isEqualTo ""}) exitWith {};

private _garrisons = PGVAR(playerGarrisons, []) select {(_x select 0) isNotEqualTo _marker};

if (_infantry isNotEqualTo [] || {_vehicles isNotEqualTo []}) then {
    _garrisons pushBack [_marker, _infantry, _vehicles];
};

PSVAR(playerGarrisons, _garrisons);
