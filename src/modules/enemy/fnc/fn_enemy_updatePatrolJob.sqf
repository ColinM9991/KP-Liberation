/*
    File: fn_enemy_updatePatrolJob.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Follows the job of an active patrol and gives it a plain patrol once the job is done.

    Parameter(s):
        _patrol - Patrol slot [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_patrol", locationNull, [locationNull]]
];

private _profile = _patrol getVariable ["profile", locationNull];

if !([_profile] call KPLIB_fnc_profile_exists) exitWith {};

private _job = [_profile] call KPLIB_fnc_enemy_getPatrolJob;

_job params ["_kind", "_target", "_until", "_startedAt", "_marker"];

if (_kind in ["patrol", "reinforce"]) exitWith {};

private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;
private _finish = {
    _patrol setVariable ["startedAt", CBA_missionTime];
    [_profile, ["patrol", _position, -1, CBA_missionTime, ""]] call KPLIB_fnc_enemy_assignPatrolJob;
};

if (CBA_missionTime - _startedAt > JOB_TIMEOUT) exitWith {call _finish};

if (_until >= 0) exitWith {
    if (CBA_missionTime >= _until) then {call _finish};
};

if ((_position distance2D _target) > JOB_ARRIVAL_RANGE) exitWith {};

switch (_kind) do {
    case "resupply": {
        private _isVehicle = "vehicle" in ([_profile, "data", createHashMap] call KPLIB_fnc_profile_get);
        private _share = [JOB_RESUPPLY_SHARE_INFANTRY, JOB_RESUPPLY_SHARE_VEHICLE] select _isVehicle;

        if (
            !(_marker in ([] call KPLIB_fnc_campaign_getActiveSectors))
            && {[_marker, _share] call KPLIB_fnc_enemy_reinforceGarrison}
        ) then {
            [format ["Patrol resupplied %1", markerText _marker], "ENEMY"] call KPLIB_fnc_core_log;
        };

        call _finish;
    };
    case "investigate": {
        _job set [2, CBA_missionTime + JOB_SEARCH_TIME];
        ([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) set ["job", _job];
    };
    case "checkpoint": {
        _job set [2, CBA_missionTime + JOB_CHECKPOINT_TIME];
        ([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) set ["job", _job];
    };
    default {call _finish};
};
