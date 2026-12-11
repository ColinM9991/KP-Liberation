/*
    File: fn_enemy_reactToCapture.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reaction of the enemy to a sector captured by the players: the combat readiness rises, the battlegroups get new orders,
        the survivors near the sector may surrender and a counter attack is considered a little later.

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
private _increase = switch (true) do {
    case (_marker in KPLIB_sectors_capital): {(floor (random 10)) * _difficulty};
    case (_marker in KPLIB_sectors_city): {(floor (random 6)) * _difficulty};
    case (_marker in KPLIB_sectors_military): {5 + (floor (random 11)) * _difficulty};
    case (_marker in KPLIB_sectors_factory): {3 + (floor (random 7)) * _difficulty};
    case (_marker in KPLIB_sectors_tower): {floor (random 4)};
    default {0};
};

KPLIB_enemyReadiness = KPLIB_enemyReadiness + _increase;
if (KPLIB_enemyReadiness > READINESS_SOFT_CAP && {_difficulty <= READINESS_SOFT_CAP_MAX_DIFFICULTY}) then {
    KPLIB_enemyReadiness = READINESS_SOFT_CAP;
};
publicVariable "KPLIB_enemyReadiness";
stats_readiness_earned = stats_readiness_earned + _increase;

["KPLIB_ResetBattleGroups"] call CBA_fnc_localEvent;

private _captureRadius = [KPLIB_range_sectorCapture, KPLIB_range_sectorCapture * CAPITAL_CAPTURE_RADIUS_FACTOR] select (_marker in KPLIB_sectors_capital);
[markerPos _marker, _captureRadius * CAPTURE_SURRENDER_RADIUS_FACTOR, false] call KPLIB_fnc_enemy_surrenderUnits;

[KPLIB_fnc_enemy_counterAttack, [_marker], COUNTER_ATTACK_DELAY] call CBA_fnc_waitAndExecute;
