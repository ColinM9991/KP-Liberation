/*
    File: fn_player_updateGroupIcons.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the other groups of the player side on the map with an icon for their type and size,
        once they left the respawn point and the start base. The icons are rebuilt regularly, so they
        follow a group that changes its vehicle or size.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _iconed = GVAR(iconedGroups);
private _respawn = markerPos KPLIB_respawn_marker;

{
    private _group = _x;
    private _leader = leader _group;
    private _isShown = units _group isNotEqualTo []
        && {_leader distance _respawn > GROUP_ICON_RESPAWN_RADIUS}
        && {_leader distance startbase > GROUP_ICON_STARTBASE_RADIUS};

    if (_group in _iconed && {!_isShown}) then {
        clearGroupIcons _group;
        _iconed deleteAt (_iconed find _group);
    };

    if (_isShown && {!(_group in _iconed)}) then {
        private _size = count units _group;

        clearGroupIcons _group;
        _group addGroupIcon [[_group] call KPLIB_fnc_player_getGroupIcon, [0, 0]];
        _group addGroupIcon [GROUP_ICON_SIZES select ({_size >= _x} count GROUP_ICON_SIZE_STEPS), [0, 0]];
        _iconed pushBack _group;
    };
} forEach (allGroups select {_x isNotEqualTo group player && {side _x isEqualTo KPLIB_side_player}});

{
    _x setGroupIconParams [[GROUP_ICON_COLOR_AI, GROUP_ICON_COLOR_PLAYER] select (isPlayer leader _x), "", 1, true];
} forEach _iconed;

private _ticks = GVAR(groupIconTicks) + 1;

if (_ticks >= GROUP_ICON_REFRESH_TICKS) then {
    _ticks = 0;
    _iconed resize 0;
};

SVAR(groupIconTicks, _ticks);
