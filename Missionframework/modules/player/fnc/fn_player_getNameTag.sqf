/*
    File: fn_player_getNameTag.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Works out what the name tag of a unit shows: its name, the colour of its team when it is in the
        group of the player, an icon for its role and the distance the tag fades out at. The group
        leader shows from further away.

    Parameter(s):
        _unit - Unit to describe [OBJECT, defaults to objNull]

    Returns:
        [unit, name, colour, icon, range] [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

private _color = if (_unit in units group player) then {
    GVAR(nameTagColors) getOrDefault [_unit getVariable ["KPLIB_squad_color", "MAIN"], NAME_TAG_COLOR_MAIN]
} else {
    NAME_TAG_COLOR_OTHER
};

private _icon = switch (true) do {
    case (lifeState _unit == INCAPACITATED): {NAME_TAG_ICON_WOUNDED};
    case (_unit == ([] call KPLIB_fnc_command_getCommander)): {NAME_TAG_ICON_COMMANDER};
    case (_unit == leader group _unit && {count units group _unit > 1}): {NAME_TAG_ICON_LEADER};
    case (isFormationLeader _unit && {count formationMembers _unit > 1}): {NAME_TAG_ICON_FORMATION_LEADER};
    default {NAME_TAG_ICON_SOLDIER};
};

private _range = [NAME_TAG_DISTANCE, NAME_TAG_DISTANCE * NAME_TAG_LEADER_FACTOR] select (_unit == leader group player);

[_unit, [_unit] call KPLIB_fnc_player_getUnitName, _color, _icon, _range]
