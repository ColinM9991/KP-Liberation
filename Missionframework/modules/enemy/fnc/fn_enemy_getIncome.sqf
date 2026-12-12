/*
    File: fn_enemy_getIncome.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Works out the strength points the enemy commander earns per planning step. The income follows the
        share of the map the enemy still holds, weighted by sector type, so that taking capitals, bases
        and factories starves it. Aggressivity, the adaptive strength and the readiness scale it.

    Parameter(s):
        None

    Returns:
        Strength points [NUMBER]
*/

#include "..\defines.hpp"


private _playerSectors = [] call KPLIB_fnc_campaign_getPlayerSectors;
private _total = 0;
private _held = 0;

{
    _x params ["_sectors", "_value"];

    _total = _total + _value * count _sectors;
    _held = _held + _value * count (_sectors - _playerSectors);
} forEach COMMANDER_SECTOR_VALUES;

if (_total isEqualTo 0) exitWith {0};

COMMANDER_BASE_INCOME
* (_held / _total)
* KPLIB_param_aggressivity
* ([] call KPLIB_fnc_enemy_getStrengthFactor)
* (0.5 + ([] call KPLIB_fnc_enemy_getReadiness) / 100)
