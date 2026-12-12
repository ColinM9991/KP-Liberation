/*
    File: fn_intel_openMissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the secondary missions dialog and keeps it up to date while it is open.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

createDialog "KPLIB_intel_missions";

private _display = findDisplay MISSIONS_IDD;
private _list = _display displayCtrl MISSIONS_IDC_LIST;

{
    private _task = GVAR(tasks) get _x;

    [_list, localize (_task get "title"), "", format [localize "STR_SECONDARY_COST_VALUE", [] call (_task get "getCost")], _task get "image", UI_RGBA_WHITE] call KPLIB_fnc_core_addListRow;
} forEach GVAR(taskOrder);

_list lnbSetCurSelRow 0;

[] call KPLIB_fnc_intel_updateMissionsDialog;

[{
    params ["", "_handle"];

    if (isNull (findDisplay MISSIONS_IDD)) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
    };

    if (!alive player) exitWith {
        closeDialog 0;
        [_handle] call CBA_fnc_removePerFrameHandler;
    };

    [] call KPLIB_fnc_intel_updateMissionsDialog;
}, MISSIONS_UPDATE_INTERVAL] call CBA_fnc_addPerFrameHandler;
