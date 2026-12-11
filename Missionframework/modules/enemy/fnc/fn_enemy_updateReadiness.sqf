/*
    File: fn_enemy_updateReadiness.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Moves the readiness over time and schedules its next run: up while the enemy is weak for the
        number of sectors the players hold, down once the players hold nearly all of them.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _sectors = count ([] call KPLIB_fnc_campaign_getPlayerSectors);
private _readiness = PGVAR(readiness, 0);

if (_sectors >= (count KPLIB_sectors_all) * READINESS_DECAY_SECTOR_SHARE) then {
    if (_readiness > 0) then {
        [-READINESS_STEP] call KPLIB_fnc_enemy_addReadiness;
    };
} else {
    if ((_readiness < _sectors * 2 && {_readiness < 35}) || {_readiness < _sectors * 1.25 && {_readiness < 60}}) then {
        [READINESS_STEP] call KPLIB_fnc_enemy_addReadiness;
    };
};

[KPLIB_fnc_enemy_updateReadiness, [], READINESS_TICK_MIN + random READINESS_TICK_RANDOM] call CBA_fnc_waitAndExecute;
