/*
    File: fn_player_updateOverlayUnits.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Collects the groups and units the 3D overlay draws.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _options = GVAR(options);
private _groups = [];
private _units = [];

if (_options get "groupOverlay") then {
    private _side = side group player;

    _groups = (allGroups select {
        side _x == _side
        && {isPlayer leader _x}
        && {count units _x > 1 || {leader _x != player}}
    }) apply {
        [_x, format ["%1 - %2", groupId _x, name leader _x]]
    };
};

if (_options get "nameTags") then {
    private _leader = leader group player;
    private _vehicle = vehicle player;

    _units = ((units KPLIB_side_player) select {
        alive _x
        && {_x != player}
        && {vehicle _x != _vehicle}
        && {_x == _leader || {_x distance player < NAME_TAG_DISTANCE}}
    }) apply {
        [_x] call KPLIB_fnc_player_getNameTag
    };
};

SVAR(overlayGroups, _groups);
SVAR(overlayUnits, _units);
