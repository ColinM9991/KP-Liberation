/*
    File: fn_build_isEditable.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-13
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if a saved FOB object can be moved or removed in build mode.

    Parameter(s):
        _object - Object to check [OBJECT, defaults to objNull]

    Returns:
        Object can be edited [BOOL]
*/

params [
    ["_object", objNull, [objNull]]
];

private _class = typeOf _object;

(_class in KPLIB_b_deco_classes || {_class in KPLIB_b_allVeh_classes})
&& {_class isNotEqualTo KPLIB_b_fobBuilding}
&& {[_object] call KPLIB_fnc_fob_isSavedObject}
&& {((crew _object) findIf {alive _x}) isEqualTo -1}
&& {((attachedObjects _object) findIf {!isNull _x}) isEqualTo -1}
