/*
    File: fn_campaign_getNearObjective.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the sector objective the player stands next to and can secure with the hold action.

    Parameter(s):
        None

    Returns:
        Objective, objNull when none is in reach [OBJECT]
*/

#include "..\defines.hpp"

private _default = [-1, objNull];

PGVAR(objectiveCache, _default) params ["_checkedAt", "_object"];

if ((time - _checkedAt) < OBJECTIVE_CHECK_INTERVAL) exitWith {_object};

private _objects = (nearestObjects [player, [], OBJECTIVE_ACTION_RANGE]) select {_x getVariable ["KPLIB_campaign_objective", false]};
private _cache = [time, _objects param [0, objNull]];

SVAR(objectiveCache, _cache);

_cache select 1
