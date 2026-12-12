/*
    File: fn_core_protectObject.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Turns damage and simulation off or on for an object.

    Parameter(s):
        _obj - Object to change [OBJECT, defaults to objNull]
        _enable - Whether damage and simulation are on [BOOL, defaults to true]

    Returns:
        Nothing
*/

params [
    ["_obj", objNull, [objNull]],
    ["_enable", true, [false]]
];

if (isNull _obj) exitWith {
    ["Null object given", "ERROR"] call KPLIB_fnc_core_log;
};

_obj allowDamage _enable;
_obj enableSimulation _enable;
