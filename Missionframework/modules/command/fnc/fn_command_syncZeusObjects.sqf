/*
    File: fn_command_syncZeusObjects.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps the objects every Zeus may edit up to date.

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
    _classes = createHashMapFromArray (([KPLIB_b_potato01] + KPLIB_crates) apply {[_x, true]});
    _classes merge KPLIB_b_allVeh_classes;

    if (KPLIB_param_zeusAddEnemies) then {
        _classes merge KPLIB_o_allVeh_classes;
    };

    SVAR(zeusClasses, _classes);
};

private _editable = allUnits select {
    alive _x
    && {
        side group _x isEqualTo KPLIB_side_player
        || {KPLIB_param_zeusAddEnemies && {side group _x isNotEqualTo KPLIB_side_civilian}}
    }
    && {!(ZEUS_SUPPORT_HQ_NAME in (vehicleVarName _x))}
};

_editable append (vehicles select {
    alive _x
    && {isNull (attachedTo _x)}
    && {
        (typeOf _x) in _classes
        || {_x getVariable ["KPLIB_captured", false]}
        || {_x getVariable ["KPLIB_seized", false]}
    }
});

_editable append switchableUnits;
_editable append (allPlayers - (entities "HeadlessClient_F"));

{
    private _current = curatorEditableObjects _x;

    _x addCuratorEditableObjects [_editable - _current, true];
    _x removeCuratorEditableObjects [_current select {!alive _x || {!isNull (attachedTo _x)}}, true];
} forEach _curators;
