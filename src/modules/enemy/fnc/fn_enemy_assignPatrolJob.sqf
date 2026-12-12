/*
    File: fn_enemy_assignPatrolJob.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Puts a patrol profile on a job and routes it there, virtual or spawned.

    Parameter(s):
        _profile - Patrol profile [LOCATION, defaults to locationNull]
        _job - Job in the format of KPLIB_fnc_enemy_getPatrolJob [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]],
    ["_job", [], [[]]]
];

if (_job isEqualTo [] || {!([_profile] call KPLIB_fnc_profile_exists)}) exitWith {};

([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) set ["job", _job];

_job params ["_kind", "_target"];

private _route = if (_kind isEqualTo "patrol") then [{[_target] call KPLIB_fnc_enemy_getPatrolRoute}, {[_target]}];

[_profile, _route] call KPLIB_fnc_profile_setRoute;

private _group = [_profile, "group", grpNull] call KPLIB_fnc_profile_get;

if (([_profile, "isReal", false] call KPLIB_fnc_profile_get) && {!isNull _group}) then {
    [_group, _job] call KPLIB_fnc_enemy_routePatrol;
};

[format ["Patrol at %1 takes the %2 job", mapGridPosition ([_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get), _kind], "ENEMY"] call KPLIB_fnc_core_log;
