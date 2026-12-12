/*
    File: fn_intel_updateMissionsDialog.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates the intel shown on the task board, marks the running missions and tells whether the selected one can be started.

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
private _running = PGVAR(running, []);

{
    private _color = [UI_RGBA_WHITE, MISSION_RUNNING_COLOR] select (_x in _running);

    _list lnbSetColor [[_forEachIndex, 0], _color];
    _list lnbSetTextRight [[_forEachIndex, 1], format [localize "STR_SECONDARY_COST_VALUE", [_x] call KPLIB_fnc_intel_getTaskCost]];
} forEach GVAR(taskOrder);

private _selected = [GVAR(taskOrder), lnbCurSelRow _list, MISSION_NONE] call KPLIB_fnc_core_selectOrDefault;
private _cost = [_selected] call KPLIB_fnc_intel_getTaskCost;
private _tooltip = switch (true) do {
    case (_selected in _running): {localize "STR_SECONDARY_IN_PROGRESS"};
    case (count _running >= MISSION_MAX_RUNNING): {format [localize "STR_SECONDARY_TOO_MANY", MISSION_MAX_RUNNING]};
    case (_cost > _intel): {localize "STR_SECONDARY_NOT_ENOUGH_INTEL"};
    default {""};
};

_start ctrlEnable (_tooltip isEqualTo "");
_start ctrlSetTooltip _tooltip;

(_display displayCtrl MISSIONS_IDC_INTEL) ctrlSetText str round _intel;

private _costLabel = _display displayCtrl MISSIONS_IDC_COST;
_costLabel ctrlSetText format [localize "STR_SECONDARY_COST_HAVE", _cost, round _intel];
_costLabel ctrlSetTextColor ([UI_RGBA_INTEL, UI_RGBA_AMMO] select (_cost > _intel));
