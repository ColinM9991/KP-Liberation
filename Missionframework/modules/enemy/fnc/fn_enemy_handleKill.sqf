/*
    File: fn_enemy_handleKill.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        EntityKilled handler on the server. A kill by the player side near an enemy capital raises the
        readiness, and every such kill shifts the weights towards what the killer used.

    Parameter(s):
        _unit - Killed unit or vehicle [OBJECT, defaults to objNull]
        _killer - Killer [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]],
    ["_killer", objNull, [objNull]]
];

if (side _killer isNotEqualTo KPLIB_side_player) exitWith {};

private _enemyCapitals = KPLIB_sectors_capital - ([] call KPLIB_fnc_campaign_getPlayerSectors);

if ((_enemyCapitals findIf {_unit distance (markerPos _x) < READINESS_CAPITAL_KILL_RADIUS}) > -1) then {
    [READINESS_CAPITAL_KILL_GAIN * KPLIB_param_difficulty] call KPLIB_fnc_enemy_addReadiness;
};

private _change = [0, 0, 0];

if (_killer isKindOf "Man") then {
    _change = WEIGHTS_INFANTRY_KILL;
} else {
    private _type = toLower (typeOf (vehicle _killer));

    if (_type in KPLIB_allLandVeh_classes) then {
        _change = _change vectorAdd WEIGHTS_ARMOR_KILL;
    };
    if (_type in KPLIB_allAirVeh_classes) then {
        _change = _change vectorAdd WEIGHTS_AIR_KILL;
    };
};

private _weights = (PGVAR(weights, WEIGHTS_DEFAULT) vectorAdd _change) apply {0 max (_x min WEIGHT_MAX)};
PSVAR(weights, _weights);
