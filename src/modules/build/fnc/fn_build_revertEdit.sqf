/*
    File: fn_build_revertEdit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-13
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Drops a pending move or removal and shows the saved object again.

    Parameter(s):
        _preview - Preview object of the edit [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_preview", objNull, [objNull]]
];

private _editCart = GVAR(editCart);
private _index = _editCart find _preview;

if (_index isEqualTo -1) exitWith {};

private _source = _preview getVariable ["KPLIB_build_source", objNull];

_editCart deleteAt _index;
deleteVehicle _preview;

if (!isNull _source) then {
    _source hideObject false;
    GVAR(editableObjects) pushBackUnique _source;
};

if (GVAR(cursorObject) isEqualTo _preview) then {
    SVAR(cursorObject, objNull);
};

[] call KPLIB_fnc_build_refreshEditList;
