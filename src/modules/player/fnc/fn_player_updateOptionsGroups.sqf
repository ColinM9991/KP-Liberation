/*
    File: fn_player_updateOptionsGroups.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Refreshes the group list, the list of possible new leaders and the leader only controls of the
        player options dialog when the groups of the player side changed.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _display = findDisplay OPTIONS_IDD;

if (isNull _display) exitWith {};

private _own = group player;
private _side = side _own;
private _groups = allGroups select {side _x == _side && {isPlayer leader _x}};
private _members = (units _own) select {isPlayer _x && {_x != player}};
private _isLeader = leader _own == player;
private _entries = _groups apply {[groupId _x, name leader _x, str count units _x, _x == _own]};
private _signature = [_entries, _members, _isLeader];

if (_signature isEqualTo GVAR(optionsSignature)) exitWith {};

private _list = _display displayCtrl OPTIONS_IDC_GROUPS;
private _combo = _display displayCtrl OPTIONS_IDC_MEMBERS;
private _selected = [GVAR(optionsGroups), lnbCurSelRow _list, _own] call KPLIB_fnc_core_selectOrDefault;

if !(_selected in _groups) then {
    _selected = _own;
};

lnbClear _list;
{
    _x params ["_name", "_leader", "_count", "_isOwn"];

    [_list, _name, _leader, _count, UI_ICON_UNITS, [UI_RGBA_MUTED, UI_RGBA_ACTIVE] select _isOwn] call KPLIB_fnc_core_addListRow;
} forEach _entries;
_list lnbSetCurSelRow (_groups find _selected);

lbClear _combo;
{
    _combo lbAdd name _x;
} forEach _members;
_combo lbSetCurSel 0;

{
    (_display displayCtrl _x) ctrlEnable _isLeader;
} forEach OPTIONS_IDCS_LEADER;

if (_own != GVAR(optionsGroup)) then {
    (_display displayCtrl OPTIONS_IDC_GROUP_NAME) ctrlSetText groupId _own;
    SVAR(optionsGroup, _own);
};

SVAR(optionsSignature, _signature);
SVAR(optionsGroups, _groups);
SVAR(optionsMembers, _members);
