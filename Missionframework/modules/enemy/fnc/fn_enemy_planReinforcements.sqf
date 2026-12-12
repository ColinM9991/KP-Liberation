/*
    File: fn_enemy_planReinforcements.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Picks the radio tower a garrison calls and works out when its reinforcements are due.

    Parameter(s):
        _request - Watched garrison [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_request", locationNull, [locationNull]]
];

private _marker = _request getVariable "marker";
private _position = markerPos _marker;
private _tower = [_position, KPLIB_side_enemy, KPLIB_range_radioTowerScan * REINFORCEMENT_TOWER_RANGE_FACTOR] call KPLIB_fnc_campaign_getNearestTower;

_request setVariable ["tower", _tower];
_request setVariable ["calledAt", CBA_missionTime];

if (_tower isEqualTo "") exitWith {};

private _kilometres = ((markerPos _tower) distance _position) / 1000;
private _delay = ((_kilometres ^ REINFORCEMENT_DISTANCE_EXPONENT) * REINFORCEMENT_TIME_PER_KM) / (KPLIB_param_difficulty * KPLIB_param_aggressivity);

if (([_marker] call KPLIB_fnc_campaign_getSectorType) isEqualTo "capital") then {
    _delay = _delay * REINFORCEMENT_CAPITAL_TIME_FACTOR;
};

_request setVariable ["calledAt", CBA_missionTime + _delay];
