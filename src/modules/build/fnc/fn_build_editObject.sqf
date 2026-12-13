/*
    File: fn_build_editObject.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-13
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks a saved object to be moved or removed, replacing it with a local preview until the build is confirmed.

    Parameter(s):
        _object - Saved object or its preview [OBJECT, defaults to objNull]
        _action - "move" or "remove" [STRING, defaults to "move"]

    Returns:
        Preview object [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]],
    ["_action", "move", [""]]
];

if (isNull _object) exitWith {objNull};

if (_object in GVAR(editCart)) exitWith {
    _object setVariable ["KPLIB_build_editAction", _action];
    [] call KPLIB_fnc_build_refreshEditList;

    _object
};

private _className = typeOf _object;
private _itemData = [_className] + ([_className] call KPLIB_fnc_core_getBuildCost);
private _preview = _itemData call KPLIB_fnc_build_createObject;

_preview setVectorDirAndUp [vectorDir _object, vectorUp _object];
_preview setPosWorld (getPosWorld _object);
_preview setVariable ["KPLIB_build_validPlacement", true];
_preview setVariable ["KPLIB_build_source", _object];
_preview setVariable ["KPLIB_build_editAction", _action];

_object hideObject true;

private _editable = GVAR(editableObjects) - [_object];
SVAR(editableObjects, _editable);

GVAR(editCart) pushBack _preview;
[] call KPLIB_fnc_build_refreshEditList;

_preview
