/*
    File: fn_enemy_getIncome.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Works out the strength points the enemy commander earns per planning step.

    Parameter(s):
        None

    Returns:
        Strength points [NUMBER]
*/

#include "..\defines.hpp"


private _values = createHashMapFromArray COMMANDER_SECTOR_VALUES;
private _total = 0;
private _held = 0;

{
    _total = _total + (_values get ([_x] call KPLIB_fnc_campaign_getSectorType));
} forEach KPLIB_sectors_all;

{
    _held = _held + (_values get ([_x] call KPLIB_fnc_campaign_getSectorType));
} forEach ([] call KPLIB_fnc_campaign_getEnemySectors);

if (_total isEqualTo 0) exitWith {0};

COMMANDER_BASE_INCOME
* (_held / _total)
* KPLIB_param_aggressivity
* ([] call KPLIB_fnc_enemy_getStrengthFactor)
* (0.5 + ([] call KPLIB_fnc_enemy_getReadiness) / 100)
