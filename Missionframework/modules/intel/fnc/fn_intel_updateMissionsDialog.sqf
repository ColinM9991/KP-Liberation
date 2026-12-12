/*
    File: fn_intel_updateMissionsDialog.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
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

private _isRunning = _running isNotEqualTo MISSION_NONE;
private _runningIndex = GVAR(taskOrder) find _running;

if (_isRunning && {(lnbCurSelRow _list) isNotEqualTo _runningIndex}) then {
    _list lnbSetCurSelRow _runningIndex;
};

_list ctrlEnable !_isRunning;

private _selected = [GVAR(taskOrder), lnbCurSelRow _list, MISSION_NONE] call KPLIB_fnc_core_selectOrDefault;
private _cost = [] call ((GVAR(tasks) getOrDefault [_selected, createHashMap]) getOrDefault ["getCost", {0}]);
private _tooltip = switch (true) do {
    case (_isRunning): {localize "STR_SECONDARY_IN_PROGRESS"};
    case (_cost > _intel): {localize "STR_SECONDARY_NOT_ENOUGH_INTEL"};
    default {""};
};

_start ctrlEnable (_tooltip isEqualTo "");
_start ctrlSetTooltip _tooltip;

(_display displayCtrl MISSIONS_IDC_INTEL) ctrlSetText str round _intel;

private _costLabel = _display displayCtrl MISSIONS_IDC_COST;
_costLabel ctrlSetText format [localize "STR_SECONDARY_COST_HAVE", _cost, round _intel];
_costLabel ctrlSetTextColor ([UI_RGBA_INTEL, UI_RGBA_AMMO] select (_cost > _intel));
