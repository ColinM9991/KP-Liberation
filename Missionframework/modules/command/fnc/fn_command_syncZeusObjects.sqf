/*
    File: fn_command_syncZeusObjects.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Makes the player side units, the buildable and captured vehicles and the resource crates editable for every Zeus,
        and removes dead or attached objects again. Enemy units and vehicles are included when the setting allows it.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _curators = allCurators select {!isNull (getAssignedCuratorUnit _x)};

if (_curators isEqualTo []) exitWith {};

private _classes = GVAR(zeusClasses);

if (isNil "_classes") then {
    private _editableClasses = [toLower KPLIB_b_potato01] + KPLIB_crates + KPLIB_b_light_classes + KPLIB_b_heavy_classes
        + KPLIB_b_air_classes + KPLIB_b_static_classes + KPLIB_b_support_classes;

    if (KPLIB_param_zeusAddEnemies) then {
        _editableClasses append KPLIB_o_allVeh_classes;
    };

    _classes = createHashMapFromArray (_editableClasses apply {[_x, true]});
    SVAR(zeusClasses, _classes);
};

private _editable = allUnits select {
    alive _x
    && {
        side group _x isEqualTo KPLIB_side_player
        || {KPLIB_param_zeusAddEnemies && {side group _x isNotEqualTo KPLIB_side_civilian}}
    }
    && {!(ZEUS_SUPPORT_HQ_NAME in (str _x))}
};

_editable append (vehicles select {
    alive _x
    && {isNull (attachedTo _x)}
    && {
        (toLower (typeOf _x)) in _classes
        || {_x getVariable ["KPLIB_captured", false]}
        || {_x getVariable ["KPLIB_seized", false]}
    }
});

_editable append switchableUnits;
_editable append playableUnits;

{
    private _current = curatorEditableObjects _x;

    _x addCuratorEditableObjects [_editable - _current, true];
    _x removeCuratorEditableObjects [_current select {!alive _x || {!isNull (attachedTo _x)}}, true];
} forEach _curators;
