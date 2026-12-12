/*
    File: fn_player_selectGroupLeader.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Hands the lead of the group of the player to the member selected in the player options dialog.
        Only the group leader can hand over the lead.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _group = group player;
private _combo = (findDisplay OPTIONS_IDD) displayCtrl OPTIONS_IDC_MEMBERS;
private _unit = [GVAR(optionsMembers), lbCurSel _combo, objNull] call KPLIB_fnc_core_selectOrDefault;

if (leader _group != player || {!(_unit in units _group)}) exitWith {};

["KPLIB_player_event_leaderSelected", [_group, _unit]] call CBA_fnc_globalEvent;
