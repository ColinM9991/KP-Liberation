/*
    File: fn_campaign_getScanSectors.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        List function of the sector state machine. Once every SECTOR_SCAN_INTERVAL seconds it hands the
        machine the sectors that need attention and nothing in between, so the machine does not walk
        the whole map one sector per frame. A sector resting in the enemy state is only listed while
        player side units are inside the activation range, a sector resting in the held state only
        while enemy units are inside its capture area. Sectors in any other state, and resting sectors
        whose owner changed, are always listed. The area tests are wider than the scans of the states,
        which still make the decision.

    Parameter(s):
        None

    Returns:
        Sector namespaces to process [ARRAY of LOCATIONs]
*/

#include "..\defines.hpp"

private _stateMachine = GVAR(sectorMachine);

if (isNil "_stateMachine") exitWith {GVAR(sectors)};

if (time < GVAR(nextSectorScan)) exitWith {[]};

SVAR(nextSectorScan, time + SECTOR_SCAN_INTERVAL);

private _playerSectors = PGVAR(playerSectors, []);
private _activationRange = [[] call KPLIB_fnc_core_getEnemyCount] call KPLIB_fnc_campaign_getActivationRange;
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
