/*
    File: fn_command_getGarrisonCandidates.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the AI that a player can hand over to a sector garrison: the AI in their own group and nearby AI groups.

    Parameter(s):
        _player - Player [OBJECT, defaults to objNull]

    Returns:
        [label, group or grpNull for the player's own AI, units] for each candidate [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]]
];

private _candidates = [];
private _ownAi = (units group _player) select {alive _x && {!isPlayer _x} && {(_x distance2D _player) < GARRISON_ASSIGN_RANGE}};

if (_ownAi isNotEqualTo []) then {
    _candidates pushBack [format [localize "STR_GARRISON_OWN_AI", count _ownAi], grpNull, _ownAi];
};

{
    private _units = (units _x) select {alive _x};

    _candidates pushBack [format ["%1 (%2)", groupId _x, count _units], _x, _units];
} forEach (allGroups select {
    side _x isEqualTo KPLIB_side_player
    && {_x isNotEqualTo group _player}
    && {((units _x) findIf {isPlayer _x}) isEqualTo -1}
    && {((units _x) findIf {alive _x}) isNotEqualTo -1}
    && {(leader _x distance2D _player) < GARRISON_ASSIGN_RANGE}
});

_candidates
