/*
    File: fn_core_applyObjectInits.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs every matching KPLIB_objectInits entry once on an object as it initializes on this machine.

    Parameter(s):
        _object - Object to initialize [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object || {_object getVariable ["KPLIB_core_objectInitDone", false]}) exitWith {};

_object setVariable ["KPLIB_core_objectInitDone", true];

private _type = typeOf _object;
private _cache = GVAR(objectInitsCache);
private _elements = _cache get _type;

if (isNil "_elements") then {
    _elements = KPLIB_objectInits select {
        _x params ["_classes", "", ["_inheritance", false]];

        if (_inheritance) then [
            {(_classes findIf {_object isKindOf _x}) isNotEqualTo -1},
            {(_classes findIf {_x == _type}) isNotEqualTo -1}
        ]
    };

    _cache set [_type, _elements];
};

{
    _object call (_x select 1);
} forEach _elements;
