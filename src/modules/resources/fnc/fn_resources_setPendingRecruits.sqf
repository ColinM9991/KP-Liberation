/*
    File: fn_resources_setPendingRecruits.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reserves unit capacity for the recruits still waiting in a group's spawn queue.

    Parameter(s):
        _group - Recruiting group [GROUP, defaults to grpNull]
        _remaining - Pending recruits [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_group", grpNull, [grpNull]],
    ["_remaining", 0, [0]]
];

if (!isServer || {isNull _group}) exitWith {};

private _pending = PGVAR(pendingRecruits, []);

if (_remaining > 0) then {
    _pending pushBackUnique _group;
};

_group setVariable ["KPLIB_resources_pendingRecruits", _remaining];
SVAR(pendingRecruits, _pending);
