/*
    File: fn_command_requestGarrisonAssign.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Asks the server to add the AI selected in the garrison dialog to the sector garrison.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay GARRISON_IDD;
private _list = _display displayCtrl GARRISON_LIST_IDC;
private _selected = lbCurSel _list;

if (_selected isEqualTo -1) exitWith {};

private _netId = _list lbData _selected;
private _group = [groupFromNetId _netId, grpNull] select (_netId isEqualTo "");

["KPLIB_command_event_garrisonAssignRequested", [player, player getVariable ["KPLIB_command_garrisonSector", ""], _group]] call CBA_fnc_serverEvent;
