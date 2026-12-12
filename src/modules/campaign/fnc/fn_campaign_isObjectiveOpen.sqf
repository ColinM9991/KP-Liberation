/*
    File: fn_campaign_isObjectiveOpen.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a sector objective still has to be dealt with.

    Parameter(s):
        _object - Objective [OBJECT, defaults to objNull]

    Returns:
        The objective is open [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object || {_object getVariable ["KPLIB_campaign_objectiveDone", false]}) exitWith {false};

private _definition = GVAR(objectiveKinds) getOrDefault [_object getVariable ["KPLIB_campaign_objectiveKind", ""], createHashMap];

[_object] call (_definition getOrDefault ["isOpen", {alive (_this select 0)}])
