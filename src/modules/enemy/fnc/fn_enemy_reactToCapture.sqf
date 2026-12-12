/*
    File: fn_enemy_reactToCapture.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs the reaction of the enemy to a sector captured by the players.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]]
];

private _difficulty = KPLIB_param_difficulty;
private _sectorType = [_marker] call KPLIB_fnc_campaign_getSectorType;
private _increase = switch (_sectorType) do {
    case "capital": {(floor (random 10)) * _difficulty};
    case "city": {(floor (random 6)) * _difficulty};
    case "military": {5 + (floor (random 11)) * _difficulty};
    case "factory": {3 + (floor (random 7)) * _difficulty};
    case "tower": {floor (random 4)};
    default {0};
};

[_increase] call KPLIB_fnc_enemy_addReadiness;
GVAR(fortifications) deleteAt _marker;
GVAR(garrisonRecords) deleteAt _marker;
GVAR(silencedSectors) deleteAt (GVAR(silencedSectors) find _marker);

[] call KPLIB_fnc_enemy_redirectBattlegroups;

private _captureRadius = [KPLIB_range_sectorCapture, KPLIB_range_sectorCapture * CAPITAL_CAPTURE_RADIUS_FACTOR] select (_sectorType isEqualTo "capital");
[markerPos _marker, _captureRadius * CAPTURE_SURRENDER_RADIUS_FACTOR, false] call KPLIB_fnc_enemy_surrenderUnits;

["counterAttack", _marker] call KPLIB_fnc_enemy_planOperation;
