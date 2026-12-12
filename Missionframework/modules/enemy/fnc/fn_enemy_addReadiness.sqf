/*
    File: fn_enemy_addReadiness.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Raises or lowers the combat readiness of the enemy. It never drops below zero and stops at the
        soft cap unless the difficulty is above the level the cap applies to.

    Parameter(s):
        _amount - Change in percent, negative to lower it [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_amount", 0, [0]]
];

private _readiness = (PGVAR(readiness, 0) + _amount) max 0;

if (_readiness > READINESS_SOFT_CAP && {KPLIB_param_difficulty <= READINESS_SOFT_CAP_MAX_DIFFICULTY}) then {
    _readiness = READINESS_SOFT_CAP;
};

PSVAR(readiness, _readiness);

if (_amount > 0) then {
    ["stats_readiness_earned", _amount] call KPLIB_fnc_campaign_addStat;
};
