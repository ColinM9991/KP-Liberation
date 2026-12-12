/*
    File: fn_enemy_startPatrolGroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a freshly spawned patrol group on its job and hands it to a headless client.

    Parameter(s):
        _group - Patrol group [GROUP, defaults to grpNull]
        _job - Job in the format of KPLIB_fnc_enemy_getPatrolJob [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_group", grpNull, [grpNull]],
    ["_job", [], [[]]]
];

if (isNull _group) exitWith {};

[_group, _job] call KPLIB_fnc_enemy_routePatrol;

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

if (!isNull _headlessClient) then {
    _group setGroupOwner (owner _headlessClient);
};
