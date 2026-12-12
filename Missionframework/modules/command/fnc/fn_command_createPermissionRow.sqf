/*
    File: fn_command_createPermissionRow.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the row of one player to the permissions dialog: the name, one toggle per permission and the buttons to grant or deny everything.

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
    ["_row", 0, [0]]
];

private _group = _display displayCtrl PERMISSIONS_GROUP_IDC;
private _y = _row * PERMISSIONS_ROW_HEIGHT;

if (_row % 2 isEqualTo 0) then {
    private _stripe = _display ctrlCreate ["ctrlStatic", -1, _group];
    _stripe ctrlSetPosition [0, _y, PERMISSIONS_ROW_WIDTH, PERMISSIONS_ROW_HEIGHT];
    _stripe ctrlSetBackgroundColor PERMISSIONS_COLOR_STRIPE;
    _stripe ctrlCommit 0;
};

private _label = _display ctrlCreate ["KPLIB_ui_text", -1, _group];
_label ctrlSetPosition [0, _y, PERMISSIONS_NAME_WIDTH, PERMISSIONS_ROW_HEIGHT];
_label ctrlSetText _name;
_label ctrlSetFontHeight PERMISSIONS_FONT_HEIGHT;
_label ctrlCommit 0;

private _toggles = [];

{
    private _toggle = _display ctrlCreate ["RscActiveText", -1, _group];
    _toggle ctrlSetPosition [PERMISSIONS_NAME_WIDTH + _forEachIndex * PERMISSIONS_COLUMN_WIDTH, _y, PERMISSIONS_COLUMN_WIDTH, PERMISSIONS_ROW_HEIGHT];
    _toggle ctrlSetText localize format ["STR_PERMISSIONS_%1", _x];
    _toggle ctrlSetTooltip localize format ["STR_PERMISSIONS_TOOLTIP_%1", _x];
    _toggle ctrlSetFontHeight PERMISSIONS_FONT_HEIGHT;
    _toggle ctrlCommit 0;
    _toggle setVariable ["KPLIB_command_target", [_uid, _name, _forEachIndex]];
    _toggle ctrlAddEventHandler ["ButtonClick", {
        params ["_control"];

        ((_control getVariable "KPLIB_command_target") + [ctrlParent _control]) call KPLIB_fnc_command_togglePermission;
    }];

    _toggles pushBack _toggle;
} forEach ["LIGHT", "ARMORED", "AIR", "CONSTRUCTION", "RECYCLING", "MISC"];

{
    _x params ["_text", "_tooltip", "_xPosition", "_flags"];

    private _button = _display ctrlCreate ["KPLIB_ui_button", -1, _group];
    _button ctrlSetPosition [_xPosition, _y + PERMISSIONS_BUTTON_OFFSET, PERMISSIONS_BUTTON_WIDTH, PERMISSIONS_BUTTON_HEIGHT];
    _button ctrlSetText localize _text;
    _button ctrlSetTooltip localize _tooltip;
    _button ctrlSetFontHeight PERMISSIONS_FONT_HEIGHT;
    _button ctrlCommit 0;
    _button setVariable ["KPLIB_command_target", [_uid, _name, _flags]];
    _button ctrlAddEventHandler ["ButtonClick", {
        params ["_control"];

        ((_control getVariable "KPLIB_command_target") + [ctrlParent _control]) call KPLIB_fnc_command_togglePermission;
    }];
} forEach [
    ["STR_PERMISSIONS_ALL", "STR_PERMISSIONS_TOOLTIP_ALL", PERMISSIONS_BUTTON_ALL_X, PERMISSION_ALL],
    ["STR_PERMISSIONS_NONE", "STR_PERMISSIONS_TOOLTIP_NONE", PERMISSIONS_BUTTON_NONE_X, PERMISSION_NONE]
];

(_display getVariable "KPLIB_command_rows") set [_uid, _toggles];

[_display, _uid] call KPLIB_fnc_command_refreshPermissionRow;
