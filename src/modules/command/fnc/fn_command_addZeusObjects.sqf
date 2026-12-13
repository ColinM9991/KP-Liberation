/*
    File: fn_command_addZeusObjects.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the given objects that Zeus may edit to every assigned Zeus.

    Parameter(s):
        _objects - Objects to add [ARRAY of OBJECTs, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_objects", [], [[]]]
];

private _editable = _objects select {[_x] call KPLIB_fnc_command_isZeusEditable};

if (_editable isEqualTo []) exitWith {};

{
    if (!isNull (getAssignedCuratorUnit _x)) then {
        _x addCuratorEditableObjects [_editable, true];
    };
} forEach allCurators;
