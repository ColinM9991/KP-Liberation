/*
    File: fn_command_syncZeusObjects.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Brings the objects every Zeus may edit fully up to date, as a safety net for the event driven updates.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _curators = allCurators select {!isNull (getAssignedCuratorUnit _x)};

if (_curators isEqualTo []) exitWith {};

private _candidates = allUnits + vehicles + allPlayers;
private _editable = (_candidates arrayIntersect _candidates) select {[_x] call KPLIB_fnc_command_isZeusEditable};

_editable append switchableUnits;

{
    private _current = curatorEditableObjects _x;

    _x addCuratorEditableObjects [_editable - _current, true];
    _x removeCuratorEditableObjects [_current select {!alive _x || {!isNull (attachedTo _x)}}, true];
} forEach _curators;
