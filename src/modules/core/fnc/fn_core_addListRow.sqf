/*
    File: fn_core_addListRow.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a row with an icon, a name, a dim sub text and a right-aligned value to a rich list, shortening text that would not fit its column.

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

#include "..\ui\style.hpp"

params [
    ["_list", controlNull, [controlNull]],
    ["_name", "", [""]],
    ["_sub", "", [""]],
    ["_value", "", [""]],
    ["_icon", "", [""]],
    ["_iconColor", [1, 1, 1, 1], [[]], 4],
    ["_data", "", [""]]
];

private _columns = (lnbGetColumnsPosition _list) + [1];
private _width = (ctrlPosition _list) select 2;
private _size = ctrlFontHeight _list;
private _fit = {
    params ["_text", "_space"];

    if ((_text getTextWidth [UI_FONT_LIST, _size]) <= _space) exitWith {_text};

    private _chars = toArray _text;
    while {_chars isNotEqualTo [] && {(((toString _chars) + "...") getTextWidth [UI_FONT_LIST, _size]) > _space}} do {
        _chars deleteAt (count _chars - 1);
    };

    (toString _chars) + "..."
};

private _hasSub = _sub isNotEqualTo "";
private _valueColumn = [1, 2] select _hasSub;
private _valueEnd = _width * (_columns select (_valueColumn + 1));
_value = [_value, _valueEnd - _width * (_columns select _valueColumn) - 0.016] call _fit;

private _iconWidth = [0, pixelW * pixelGrid * 3] select (_icon isNotEqualTo "");
private _nameSpace = [
    _valueEnd - (_value getTextWidth [UI_FONT_LIST, _size]) - 0.032,
    _width * (_columns select 1)
] select _hasSub;

private _row = _list lnbAddRow [
    [_name, _nameSpace - _iconWidth - 0.016] call _fit,
    [_sub, _width * ((_columns select 2) - (_columns select 1)) - 0.016] call _fit
];

_list lnbSetColor [[_row, 1], [1, 1, 1, 0.6]];
_list lnbSetTextRight [[_row, _valueColumn], _value];

if (_icon isNotEqualTo "") then {
    _list lnbSetPicture [[_row, 0], _icon];
    _list lnbSetPictureColor [[_row, 0], _iconColor];
    _list lnbSetPictureColorSelected [[_row, 0], _iconColor];
};

if (_data isNotEqualTo "") then {
    _list lnbSetData [[_row, 0], _data];
};

_row
