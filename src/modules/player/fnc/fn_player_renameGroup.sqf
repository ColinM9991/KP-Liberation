/*
    File: fn_player_renameGroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Renames the group of the player to the name typed in the player options dialog.
        Only the group leader can rename the group.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _group = group player;
private _name = ctrlText ((findDisplay OPTIONS_IDD) displayCtrl OPTIONS_IDC_GROUP_NAME);

if (leader _group != player || {_name == ""}) exitWith {};

_group setGroupIdGlobal [_name];
