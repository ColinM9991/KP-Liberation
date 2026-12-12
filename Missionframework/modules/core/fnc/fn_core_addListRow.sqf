/*
    File: fn_core_addListRow.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a row with an icon, a name, a dim sub text and a right-aligned value to a rich list.

    Parameter(s):
        _list - Rich list control [CONTROL, defaults to controlNull]
        _name - Main text [STRING, defaults to ""]
        _sub - Dim text after the name [STRING, defaults to ""]
        _value - Right-aligned value [STRING, defaults to ""]
        _icon - Icon path [STRING, defaults to ""]
        _iconColor - Icon colour [ARRAY, defaults to [1, 1, 1, 1]]
        _data - Row data [STRING, defaults to ""]

    Returns:
        Row index [NUMBER]
*/

params [
    ["_list", controlNull, [controlNull]],
    ["_name", "", [""]],
    ["_sub", "", [""]],
    ["_value", "", [""]],
    ["_icon", "", [""]],
    ["_iconColor", [1, 1, 1, 1], [[]], 4],
    ["_data", "", [""]]
];

private _row = _list lnbAddRow [_name, _sub];

_list lnbSetColor [[_row, 1], [1, 1, 1, 0.6]];
_list lnbSetTextRight [[_row, 1], _value];

if (_icon isNotEqualTo "") then {
    _list lnbSetPicture [[_row, 0], _icon];
    _list lnbSetPictureColor [[_row, 0], _iconColor];
    _list lnbSetPictureColorSelected [[_row, 0], _iconColor];
};

if (_data isNotEqualTo "") then {
    _list lnbSetData [[_row, 0], _data];
};

_row
