/*
    File: fn_intel_requestMission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Asks the server to start the mission selected in the missions dialog and closes the dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _index = lnbCurSelRow ((findDisplay MISSIONS_IDD) displayCtrl MISSIONS_IDC_LIST);
private _name = [GVAR(taskOrder), _index, MISSION_NONE] call KPLIB_fnc_core_selectOrDefault;

closeDialog 0;

if (_name isEqualTo MISSION_NONE) exitWith {};

["KPLIB_intel_event_missionRequested", [_name, player]] call CBA_fnc_serverEvent;
