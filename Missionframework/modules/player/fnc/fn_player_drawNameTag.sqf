/*
    File: fn_player_drawNameTag.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Draws the name tag of a unit: an icon for its role and its name, in the colour of its team when it is
        in the group of the player. The tag fades with distance, the group leader shows from further away.

    Parameter(s):
        _unit - Unit to draw the name tag for [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_unit", objNull, [objNull]]
];

private _distance = _unit distance player;
private _range = [NAME_TAG_DISTANCE, NAME_TAG_DISTANCE * NAME_TAG_LEADER_FACTOR] select (_unit == leader group player);
private _alpha = (2 - 2 * _distance / _range) min 1;

if (_alpha <= 0) exitWith {};

private _color = if (_unit in units group player) then {
    GVAR(nameTagColors) getOrDefault [_unit getVariable ["KPLIB_squad_color", "MAIN"], NAME_TAG_COLOR_MAIN]
} else {
    NAME_TAG_COLOR_OTHER
};
private _icon = switch (true) do {
    case (lifeState _unit == INCAPACITATED): {NAME_TAG_ICON_WOUNDED};
    case (_unit == GVAR(overlayCommander)): {NAME_TAG_ICON_COMMANDER};
    case (_unit == leader group _unit && {count units group _unit > 1}): {NAME_TAG_ICON_LEADER};
    case (isFormationLeader _unit && {count formationMembers _unit > 1}): {NAME_TAG_ICON_FORMATION_LEADER};
    default {NAME_TAG_ICON_SOLDIER};
};
private _position = ASLToAGL (getPosASLVisual _unit);

_position set [2, (_position select 2) + NAME_TAG_HEIGHT + _distance / (NAME_TAG_HEIGHT_FACTOR * _range)];

drawIcon3D [
    _icon,
    _color + [_alpha],
    _position,
    NAME_TAG_ICON_SIZE,
    NAME_TAG_ICON_SIZE,
    0,
    [_unit] call KPLIB_fnc_player_getUnitName,
    2,
    NAME_TAG_TEXT_SIZE,
    OVERLAY_FONT
];
