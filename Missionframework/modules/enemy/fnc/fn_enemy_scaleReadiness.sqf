/*
    File: fn_enemy_scaleReadiness.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_readinessScaleRequested handler. Multiplies the combat readiness of the enemy,
        as the reward of a secondary mission or an informant does.

    Parameter(s):
        _factor - Factor to multiply the readiness with [NUMBER, defaults to 1]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_factor", 1, [0]]
];

private _readiness = round (PGVAR(readiness, 0) * _factor);
PSVAR(readiness, _readiness);
