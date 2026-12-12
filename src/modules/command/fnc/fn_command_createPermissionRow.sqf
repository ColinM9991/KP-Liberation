/*
    File: fn_command_createPermissionRow.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the row of one player to the permissions dialog with one checkbox per permission.

    Parameter(s):
        _display - Permissions dialog [DISPLAY, defaults to displayNull]
        _uid - UID of the player, or "Default" [STRING, defaults to ""]
        _name - Name shown for the player [STRING, defaults to ""]
        _row - Row number in the list [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_display", displayNull, [displayNull]],
    ["_uid", "", [""]],
    ["_name", "", [""]],
    ["_row", 0, [0]],
    ["_isDim", false, [false]]
];

private _group = _display displayCtrl PERMISSIONS_GROUP_IDC;
private _controls = _display getVariable "KPLIB_command_controls";
private _y = _row * PERMISSIONS_ROW_HEIGHT;
private _create = {
    params ["_class", "_position"];

    private _control = _display ctrlCreate [_class, -1, _group];
    _control ctrlSetPosition _position;
    _control ctrlCommit 0;
    _controls pushBack _control;
    _control
};

if (_row % 2 isEqualTo 1) then {
    (["ctrlStatic", [0, _y, PERMISSIONS_ROW_WIDTH, PERMISSIONS_ROW_HEIGHT]] call _create) ctrlSetBackgroundColor PERMISSIONS_COLOR_STRIPE;
};

private _label = ["KPLIB_ui_text", [0, _y, PERMISSIONS_NAME_WIDTH, PERMISSIONS_ROW_HEIGHT]] call _create;
_label ctrlSetText _name;
_label ctrlSetFontHeight PERMISSIONS_FONT_HEIGHT;
_label ctrlSetTextColor ([UI_RGBA_WHITE, UI_RGBA_MUTED] select _isDim);

private _types = [] call KPLIB_fnc_command_getPermissionTypes;
private _columnWidth = [_types] call KPLIB_fnc_command_getPermissionColumnWidth;
private _cells = createHashMap;

{
    _x params ["_key", "", "_tooltip"];

    private _cell = ["KPLIB_ui_checkbox", [
        PERMISSIONS_NAME_WIDTH + _forEachIndex * _columnWidth + (_columnWidth - PERMISSIONS_CHECK_WIDTH) / 2,
        _y + PERMISSIONS_CHECK_OFFSET_Y,
        PERMISSIONS_CHECK_WIDTH,
        PERMISSIONS_CHECK_HEIGHT
    ]] call _create;

    _cell ctrlSetTooltip localize _tooltip;
    _cell setVariable ["KPLIB_command_target", [_uid, _name, _key]];
    _cell ctrlAddEventHandler ["CheckedChanged", {
        params ["_control", "_checked"];

        (_control getVariable "KPLIB_command_target") params ["_uid", "", "_key"];
        private _display = ctrlParent _control;
        private _permissions = _display getVariable "KPLIB_command_permissions";
        private _entry = _permissions getOrDefault [_uid, []];
        private _flags = [[_entry, PERMISSION_FLAGS, []] call KPLIB_fnc_core_selectOrDefault, [values _permissions] call KPLIB_fnc_command_getDefaultFlags] call KPLIB_fnc_command_resolveFlags;

        if ((_flags getOrDefault [_key, false]) isEqualTo (_checked isEqualTo 1)) exitWith {};

        ((_control getVariable "KPLIB_command_target") + [_display]) call KPLIB_fnc_command_togglePermission;
    }];

    _cells set [_key, _cell];
} forEach _types;

{
    _x params ["_text", "_tooltip", "_xPosition", "_value"];

    private _button = ["KPLIB_ui_buttonTab", [_xPosition, _y, PERMISSIONS_BUTTON_WIDTH, PERMISSIONS_ROW_HEIGHT]] call _create;
    _button ctrlSetText localize _text;
    _button ctrlSetTooltip localize _tooltip;
    _button ctrlSetFontHeight PERMISSIONS_FONT_SMALL;
    _button ctrlSetTextColor PERMISSIONS_COLOR_LINK;
    _button setVariable ["KPLIB_command_target", [_uid, _name, _value]];
    _button ctrlAddEventHandler ["ButtonClick", {
        params ["_control"];

        ((_control getVariable "KPLIB_command_target") + [ctrlParent _control]) call KPLIB_fnc_command_togglePermission;
    }];
} forEach [
    ["STR_PERMISSIONS_ALL", "STR_PERMISSIONS_TOOLTIP_ALL", PERMISSIONS_BUTTON_ALL_X, true],
    ["STR_PERMISSIONS_NONE", "STR_PERMISSIONS_TOOLTIP_NONE", PERMISSIONS_BUTTON_NONE_X, false]
];

(_display getVariable "KPLIB_command_rows") set [_uid, _cells];

[_display, _uid] call KPLIB_fnc_command_refreshPermissionRow;
