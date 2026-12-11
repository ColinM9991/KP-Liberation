/*
    File: fn_core_addObjectInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs every matching KPLIB_objectInits entry on an object. Matches are cached per class name on the core module, because the same classes are spawned many times.

    Parameter(s):
        _object - Object to initialize [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object) exitWith {
    ["Null object given"] call BIS_fnc_error;
};

private _type = typeOf _object;
private _cache = GVAR(objectInitsCache);
private _elements = _cache get _type;

if (isNil "_elements") then {
    private _typeLower = toLower _type;

    _elements = KPLIB_objectInits select {
        _x params ["_classes", "", ["_inheritance", false]];

        if (_inheritance) then [
            {(_classes findIf {_object isKindOf _x}) isNotEqualTo -1},
            {_typeLower in (_classes apply {toLower _x})}
        ]
    };

    _cache set [_type, _elements];
};

{
    _object call (_x select 1);
} forEach _elements;
