/*
    File: fn_campaign_getScanSectors.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        List function of the sector state machine. Returns the sectors that may change state.

    Parameter(s):
        None

    Returns:
        Sector namespaces to process [ARRAY of LOCATIONs]
*/

#include "..\defines.hpp"

private _stateMachine = GVAR(sectorMachine);

if (!isNil "_stateMachine" && {time < GVAR(nextSectorScan)}) exitWith {[]};

private _enemyCount = [] call KPLIB_fnc_core_getEnemyCount;
private _activationRange = [_enemyCount] call KPLIB_fnc_campaign_getActivationRange;

SVAR(scanEnemyCount, _enemyCount);
SVAR(scanActivationRange, _activationRange);

if (isNil "_stateMachine") exitWith {GVAR(sectors)};

SVAR(nextSectorScan, time + SECTOR_SCAN_INTERVAL);

private _playerSectors = PGVAR(playerSectorSet, createHashMap);
private _drones = allUnitsUAV;
private _playerUnits = (units KPLIB_side_player) + (_drones select {side _x isEqualTo KPLIB_side_player});
private _enemyUnits = (units KPLIB_side_enemy) + (_drones select {side _x isEqualTo KPLIB_side_enemy});

GVAR(sectors) select {
    private _position = SECTOR_POSITION(_x);
    private _isPlayerSector = SECTOR_MARKER(_x) in _playerSectors;

    switch ([_x, _stateMachine] call CBA_statemachine_fnc_getCurrentState) do {
        case "enemy": {
            _isPlayerSector || {(_playerUnits inAreaArray [_position, _activationRange, _activationRange]) isNotEqualTo []}
        };
        case "held": {
            !_isPlayerSector || {(_enemyUnits inAreaArray [_position, KPLIB_range_sectorCapture, KPLIB_range_sectorCapture]) isNotEqualTo []}
        };
        default {true};
    }
}
