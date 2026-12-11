/*
    File: fn_enemy_getAttackInterval.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Rolls the time until the enemy next considers an attack. It shrinks with the aggressivity, the
        strength factor and a high readiness.

    Parameter(s):
        None

    Returns:
        Seconds [NUMBER]
*/

#include "..\defines.hpp"

private _readiness = PGVAR(readiness, 0);
private _interval = (ATTACK_INTERVAL_MIN + random ATTACK_INTERVAL_RANDOM) / (([] call KPLIB_fnc_enemy_getStrengthFactor) * KPLIB_param_aggressivity);

{
    if (_readiness >= _x) then {
        _interval = _interval * 0.75;
    };
} forEach [80, 90, 95];

_interval
