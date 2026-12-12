/*
    File: fn_player_joinGroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Moves the player into the group selected in the player options dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _list = (findDisplay OPTIONS_IDD) displayCtrl OPTIONS_IDC_GROUPS;
private _group = [GVAR(optionsGroups), lnbCurSelRow _list, grpNull] call KPLIB_fnc_core_selectOrDefault;

if (isNull _group || {_group == group player}) exitWith {};

[player] join _group;
