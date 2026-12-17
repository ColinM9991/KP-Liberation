/*
    File: fn_core_offloadGroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Hands a group spawned on the server to the least loaded headless client.

    Parameter(s):
        _group - Group to hand over [GROUP, defaults to grpNull]

    Returns:
        Group was handed over [BOOL]
*/

params [
    ["_group", grpNull, [grpNull]]
];

if (!isServer || {isNull _group} || {!local _group}) exitWith {false};

private _headlessClient = [(count units _group) max 1] call KPLIB_fnc_core_getLessLoadedHC;

if (isNull _headlessClient) exitWith {false};

_group setVariable ["KPLIB_core_offloaded", true];

_group setGroupOwner (owner _headlessClient)
