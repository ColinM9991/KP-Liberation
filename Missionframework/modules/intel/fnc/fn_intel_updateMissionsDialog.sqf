/*
    File: fn_intel_updateMissionsDialog.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates the intel shown in the missions dialog and whether the selected mission can be
        started: it has to be paid for and no other mission may be running.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay MISSIONS_IDD;

if (isNull _display) exitWith {};

private _list = _display displayCtrl MISSIONS_IDC_LIST;
private _start = _display displayCtrl MISSIONS_IDC_START;
private _intel = [] call KPLIB_fnc_intel_getIntel;
private _running = PGVAR(mission, MISSION_NONE);

if (_running != MISSION_NONE && {lbCurSel _list != _running}) then {
    _list lbSetCurSel _running;
};

_list ctrlEnable (_running == MISSION_NONE);

private _cost = [KPLIB_secondary_missions_costs, lbCurSel _list, 0] call KPLIB_fnc_core_selectOrDefault;
private _tooltip = switch (true) do {
    case (_running != MISSION_NONE): {localize "STR_SECONDARY_IN_PROGRESS"};
    case (_cost > _intel): {localize "STR_SECONDARY_NOT_ENOUGH_INTEL"};
    default {""};
};

_start ctrlEnable (_tooltip isEqualTo "");
_start ctrlSetTooltip _tooltip;

(_display displayCtrl MISSIONS_IDC_INTEL) ctrlSetText (format [localize "STR_SECONDARY_INTEL", _intel]);
