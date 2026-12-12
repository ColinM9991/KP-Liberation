/*
    File: fn_player_drawNameTag.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Draws the name tag of a unit as KPLIB_fnc_player_getNameTag described it. Runs every frame, so
        only the position and the fade with distance are worked out here.

    Parameter(s):
        _unit - Unit to draw the name tag for [OBJECT, defaults to objNull]
        _name - Name to show [STRING, defaults to ""]
        _color - Colour without alpha [ARRAY, defaults to NAME_TAG_COLOR_MAIN]
        _icon - Icon path [STRING, defaults to NAME_TAG_ICON_SOLDIER]
        _range - Distance the tag fades out at [NUMBER, defaults to NAME_TAG_DISTANCE]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]],
    ["_name", "", [""]],
    ["_color", NAME_TAG_COLOR_MAIN, [[]], 3],
    ["_icon", NAME_TAG_ICON_SOLDIER, [""]],
    ["_range", NAME_TAG_DISTANCE, [0]]
];

private _distance = _unit distance player;
private _alpha = (2 - 2 * _distance / _range) min 1;

if (_alpha <= 0) exitWith {};

private _position = ASLToAGL (getPosASLVisual _unit);
_position set [2, (_position select 2) + NAME_TAG_HEIGHT + _distance / (NAME_TAG_HEIGHT_FACTOR * _range)];

drawIcon3D [
    _icon,
    _color + [_alpha],
    _position,
    NAME_TAG_ICON_SIZE,
    NAME_TAG_ICON_SIZE,
    0,
    _name,
    2,
    NAME_TAG_TEXT_SIZE,
    OVERLAY_FONT
];
