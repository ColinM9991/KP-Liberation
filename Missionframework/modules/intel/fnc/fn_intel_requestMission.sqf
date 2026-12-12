/*
    File: fn_intel_requestMission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Asks the server to start the mission selected in the missions dialog and closes the dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _index = lbCurSel ((findDisplay MISSIONS_IDD) displayCtrl MISSIONS_IDC_LIST);

closeDialog 0;

if (_index < 0) exitWith {};

["KPLIB_intel_event_missionRequested", [_index, player]] call CBA_fnc_serverEvent;
