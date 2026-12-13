/*
    File: fn_command_isZeusEditable.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns whether an object belongs in the editable objects of every Zeus.

    Parameter(s):
        _object - Object to check [OBJECT, defaults to objNull]

    Returns:
        True if Zeus may edit it [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

if (!alive _object) exitWith {false};

if (isPlayer _object) exitWith {!(_object isKindOf "HeadlessClient_F")};

if (_object isKindOf "CAManBase") exitWith {
    private _side = side group _object;

    (_side isEqualTo KPLIB_side_player || {KPLIB_param_zeusAddEnemies && {_side isNotEqualTo KPLIB_side_civilian}})
    && {!(ZEUS_SUPPORT_HQ_NAME in (vehicleVarName _object))}
};

private _classes = GVAR(zeusClasses);

if (isNil "_classes") then {
    _classes = createHashMapFromArray (([KPLIB_b_potato01] + KPLIB_crates) apply {[_x, true]});
    _classes merge KPLIB_b_allVeh_classes;

    if (KPLIB_param_zeusAddEnemies) then {
        _classes merge KPLIB_o_allVeh_classes;
    };

    SVAR(zeusClasses, _classes);
};

isNull (attachedTo _object)
&& {
    (typeOf _object) in _classes
    || {_object getVariable ["KPLIB_captured", false]}
    || {_object getVariable ["KPLIB_seized", false]}
}
