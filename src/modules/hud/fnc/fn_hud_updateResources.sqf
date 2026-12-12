/*
    File: fn_hud_updateResources.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates the resource column of the overlay.

    Parameter(s):
        _overlay       - Overlay display [DISPLAY, defaults to displayNull]
        _updateValues  - Refresh the values and not only the visibility [BOOL, defaults to true]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_overlay", displayNull, [displayNull]],
    ["_updateValues", true, [true]]
];

private _fobName = player getVariable ["KPLIB_fobName", ""];
private _show = _fobName isNotEqualTo "" || {visibleMap};

{
    (_overlay displayCtrl _x) ctrlShow _show;
} forEach OVERLAY_RSC_IDCS;

if (!_show || {!_updateValues}) exitWith {};

private _isGlobal = KPLIB_resources_global || {visibleMap};
private _title = [_fobName select [FOB_NAME_PREFIX_LENGTH], localize "STR_RESOURCE_GLOBAL"] select _isGlobal;
private _amounts = if (_isGlobal) then {
    [] call KPLIB_fnc_resources_getTotals
} else {
    ([player getVariable ["KPLIB_fobPos", [0, 0, 0]]] call KPLIB_fnc_resources_getFobResources) select [1, 3]
};
_amounts params ["_supplies", "_ammo", "_fuel"];

private _readiness = [] call KPLIB_fnc_enemy_getReadiness;
private _unitCount = [] call KPLIB_fnc_resources_getUnitCount;
private _unitCap = [] call KPLIB_fnc_resources_getUnitCap;
private _reputation = [] call KPLIB_fnc_civilian_getReputation;

{
    _x params ["_idc", "_text"];

    (_overlay displayCtrl _idc) ctrlSetText _text;
} forEach [
    [IDC_OVERLAY_RSC_LABEL_FOB, toUpper _title],
    [IDC_OVERLAY_RSC_LABEL_SUPPLIES, str floor _supplies],
    [IDC_OVERLAY_RSC_LABEL_AMMO, str floor _ammo],
    [IDC_OVERLAY_RSC_LABEL_FUEL, str floor _fuel],
    [IDC_OVERLAY_RSC_LABEL_UNITCAP, format ["%1/%2", _unitCount, _unitCap]],
    [IDC_OVERLAY_RSC_LABEL_HELIPAD, format ["%1/%2", [] call KPLIB_fnc_resources_getHeliCount, [] call KPLIB_fnc_resources_getHeliSlots]],
    [IDC_OVERLAY_RSC_LABEL_PLANE, format ["%1/%2", [] call KPLIB_fnc_resources_getPlaneCount, [] call KPLIB_fnc_resources_getPlaneSlots]],
    [IDC_OVERLAY_RSC_LABEL_ALERT, format ["%1%2", round _readiness, "%"]],
    [IDC_OVERLAY_RSC_LABEL_CIVREP, format ["%1%2", _reputation, "%"]],
    [IDC_OVERLAY_RSC_LABEL_INTEL, str round ([] call KPLIB_fnc_intel_getIntel)]
];

private _readinessColor = READINESS_COLORS select ({_readiness >= _x} count READINESS_STEPS);
private _reputationColor = switch (true) do {
    case (_reputation >= REPUTATION_STEP): {REPUTATION_COLOR_GOOD};
    case (_reputation <= -REPUTATION_STEP): {REPUTATION_COLOR_BAD};
    default {REPUTATION_COLOR_NEUTRAL};
};

(_overlay displayCtrl IDC_OVERLAY_RSC_BAR_UNITCAP) progressSetPosition (_unitCount / (_unitCap max 1));
(_overlay displayCtrl IDC_OVERLAY_RSC_BAR_ALERT) progressSetPosition (_readiness / 100);

{
    _x params ["_idc", "_color"];

    (_overlay displayCtrl _idc) ctrlSetTextColor _color;
} forEach [
    [IDC_OVERLAY_RSC_PIC_ALERT, _readinessColor],
    [IDC_OVERLAY_RSC_BAR_ALERT, _readinessColor],
    [IDC_OVERLAY_RSC_PIC_CIVREP, _reputationColor],
    [IDC_OVERLAY_RSC_LABEL_CIVREP, _reputationColor]
];
