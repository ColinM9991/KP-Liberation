/*
    File: fn_command_createPermissionHeader.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a column title for every registered permission to the permissions dialog.

    Parameter(s):
        _display - Permissions dialog [DISPLAY, defaults to displayNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_display", displayNull, [displayNull]]
];

private _controls = _display getVariable "KPLIB_command_controls";
private _types = [] call KPLIB_fnc_command_getPermissionTypes;
private _columnWidth = [_types] call KPLIB_fnc_command_getPermissionColumnWidth;
(ctrlPosition (_display displayCtrl PERMISSIONS_GROUP_IDC)) params ["_groupX"];
(ctrlPosition (_display displayCtrl PERMISSIONS_HEADER_IDC)) params ["", "_headerY", "", "_headerH"];

{
    _x params ["", "_header", "_tooltip"];

    private _label = _display ctrlCreate ["KPLIB_command_permissionHeader", -1];
    _label ctrlSetPosition [_groupX + PERMISSIONS_NAME_WIDTH + _forEachIndex * _columnWidth, _headerY, _columnWidth, _headerH];
    _label ctrlCommit 0;
    _label ctrlSetText localize _header;
    _label ctrlSetTooltip localize _tooltip;
    _controls pushBack _label;
} forEach _types;
