/*
    File: fn_core_flagGroupCleanup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks a local group to be deleted once it is empty, after its first units have joined.

    Parameter(s):
        _group - Group local to this machine [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_group", grpNull, [grpNull]]
];

if (isNull _group || {isGroupDeletedWhenEmpty _group}) exitWith {};

[{
    params ["_group"];

    isNull _group || {(units _group) isNotEqualTo []}
}, {
    params ["_group"];

    if (!isNull _group && {local _group}) then {
        _group deleteGroupWhenEmpty true;
    };
}, [_group], GROUP_CLEANUP_TIMEOUT] call CBA_fnc_waitUntilAndExecute;
