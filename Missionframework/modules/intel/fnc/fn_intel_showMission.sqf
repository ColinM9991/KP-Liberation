/*
    File: fn_intel_showMission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the picture and the briefing of the mission selected in the missions dialog.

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

(_display displayCtrl MISSIONS_IDC_IMAGE) ctrlSetText (MISSION_IMAGES select _index);
(_display displayCtrl MISSIONS_IDC_BRIEFING) ctrlSetStructuredText (parseText (localize (MISSION_BRIEFINGS select _index)));

[] call KPLIB_fnc_intel_updateMissionsDialog;
