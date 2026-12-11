/*
    File: fn_logistics_openRecycle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the recycle dialog for the given object and shows what recycling it returns.

    Parameter(s):
        _object - Object to recycle [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

if (isNull _object) exitWith {};

if (_object getVariable ["KPLIB_preplaced", false]) exitWith {
    hint localize "STR_PREPLACED_ERROR";
};

private _value = [_object] call KPLIB_fnc_logistics_getRecycleValue;

SVAR(recycleTarget, _object);

createDialog "liberation_recycle";

ctrlSetText [RECYCLE_IDC_TITLE, format [localize "STR_RECYCLING_YIELD", getText (configOf _object >> "displayName")]];

{
    ctrlSetText [_x, str (_value select _forEachIndex)];
} forEach RECYCLE_IDCS_VALUE;
