/*
    File: fn_intel_showMission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the picture, briefing and reward of the mission selected in the missions dialog.

    Parameter(s):
        _list - List of missions [CONTROL, defaults to controlNull]
        _index - Selected mission [NUMBER, defaults to -1]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_list", controlNull, [controlNull]],
    ["_index", -1, [0]]
];

if (_index < 0) exitWith {};

private _display = ctrlParent _list;

private _definition = GVAR(tasks) getOrDefault [[GVAR(taskOrder), _index, MISSION_NONE] call KPLIB_fnc_core_selectOrDefault, createHashMap];

(_display displayCtrl MISSIONS_IDC_IMAGE) ctrlSetText (_definition getOrDefault ["image", ""]);
(_display displayCtrl MISSIONS_IDC_TITLE) ctrlSetText localize (_definition getOrDefault ["title", ""]);
(_display displayCtrl MISSIONS_IDC_BRIEFING) ctrlSetStructuredText (parseText (localize (_definition getOrDefault ["briefing", ""])));
(_display displayCtrl MISSIONS_IDC_REWARD) ctrlSetText (call (_definition getOrDefault ["getReward", {""}]));

[] call KPLIB_fnc_intel_updateMissionsDialog;
