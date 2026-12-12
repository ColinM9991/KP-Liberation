/*
    File: fn_player_drawGroupIcon.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Draws the 3D icon of a group above the centre of its members. The name of the group, its leader and
        the distance show while the player looks at the icon.

    Parameter(s):
        _group - Group to draw the icon for [GROUP, defaults to grpNull]
        _label - Name of the group and its leader [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_group", grpNull, [grpNull]],
    ["_label", "", [""]]
];

private _leader = leader _group;
private _members = (units _group) select {_x distance _leader < GROUP_OVERLAY_SPREAD};

if (_members isEqualTo []) exitWith {};

private _position = [0, 0, 0];

{
    _position = _position vectorAdd (ASLToAGL (getPosASLVisual _x));
} forEach _members;
_position = _position vectorMultiply (1 / count _members);

private _height = _position select 2;

_position set [2, [GROUP_OVERLAY_HEIGHT, _height + GROUP_OVERLAY_LIFT] select (_height > GROUP_OVERLAY_HEIGHT)];

private _screenPosition = worldToScreen _position;
private _isFocused = _screenPosition isNotEqualTo []
    && {abs ((_screenPosition select 0) - 0.5) < GROUP_OVERLAY_FOCUS_X}
    && {abs ((_screenPosition select 1) - 0.5) < GROUP_OVERLAY_FOCUS_Y};
private _size = [0.8, 1] select _isFocused;
private _color = ([GROUP_OVERLAY_COLOR, GROUP_OVERLAY_COLOR_OWN] select (_group == group player)) + [[0.5, 1] select _isFocused];
private _text = "";

if (_isFocused) then {
    private _distance = player distance _position;

    _text = _label + (switch (true) do {
        case (_distance >= 1000): {format [" (%1km)", floor (_distance / 1000)]};
        case (_distance > GROUP_OVERLAY_RANGE_MIN): {format [" (%1m)", 100 * floor (_distance / 100)]};
        default {""};
    });
};

private _textSize = [0, GROUP_OVERLAY_TEXT_SIZE] select _isFocused;

drawIcon3D [GROUP_OVERLAY_ICON_RANK, _color, _position, _size / 2, _size / 2, 0, _text, 2, _textSize, OVERLAY_FONT];
drawIcon3D [GROUP_OVERLAY_ICON_FRAME, _color, _position, _size, _size, 0, "", 2, _textSize, OVERLAY_FONT];
