#include "script_components.hpp"
/*
    File: fn_overlayUpdateResources.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2020-05-01
    Last Update: 2020-09-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Update resources overlay.

    Parameter(s):
        _overlay        - Overlay display                               [DISPLAY, defaults to displayNull]
        _show           - Should the resources controls be shown        [BOOL, defaults to true]
        _updateValues   - Should values controls be updated with data   [BOOL, defaults to true]
        _resourceArea   - Name of resource area to be shown             [STRING, defaults ""]

    Returns:
        Resources overlay visible [BOOL]
*/

params [
    ["_overlay", displayNull, [displayNull]],
    ["_show", true, [true]],
    ["_updateValues", true, [true]],
    ["_resourceArea", "", [""]]
];

if (isNull _overlay) exitWith {
    ["Null overlay given"] call BIS_fnc_error;
    false
};
if (!_show) exitWith {
    {
        (_overlay displayCtrl _x) ctrlShow false;
    } forEach OVERLAY_RSC_IDCS;
    false
};

if (_updateValues) then {
    _resourceArea = [(_resourceArea select [4]), _resourceArea] select KPLIB_resources_global;

    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_FOB) ctrlSetText toUpper _resourceArea;
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_SUPPLIES) ctrlSetText str floor KPLIB_supplies;
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_AMMO) ctrlSetText str floor KPLIB_ammo;
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_FUEL) ctrlSetText str floor KPLIB_fuel;
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_UNITCAP) ctrlSetText ([([] call KPLIB_fnc_resources_getUnitCount), "/", [] call KPLIB_fnc_resources_getUnitCap] joinString "");
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_HELIPAD) ctrlSetText ([([] call KPLIB_fnc_resources_getHeliCount), "/", ([] call KPLIB_fnc_resources_getHeliSlots)] joinString "");
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_PLANE) ctrlSetText ([([] call KPLIB_fnc_resources_getPlaneCount), "/", ([] call KPLIB_fnc_resources_getPlaneSlots)] joinString "");
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_ALERT) ctrlSetText ([round ([] call KPLIB_fnc_enemy_getReadiness), "%"] joinString "");
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_CIVREP) ctrlSetText ([([] call KPLIB_fnc_civilian_getReputation),"%"] joinString "");
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_INTEL) ctrlSetText str round ([] call KPLIB_fnc_intel_getIntel);

    private _color_readiness = [0.8,0.8,0.8,1];
    if ( ([] call KPLIB_fnc_enemy_getReadiness) >= 25 ) then { _color_readiness = [0.8,0.8,0,1] };
    if ( ([] call KPLIB_fnc_enemy_getReadiness) >= 50 ) then { _color_readiness = [0.8,0.6,0,1] };
    if ( ([] call KPLIB_fnc_enemy_getReadiness) >= 75 ) then { _color_readiness = [0.8,0.3,0,1] };
    if ( ([] call KPLIB_fnc_enemy_getReadiness) >= 100 ) then { _color_readiness = [0.8,0,0,1] };

    (_overlay displayCtrl IDC_OVERLAY_RSC_PIC_ALERT) ctrlSetTextColor _color_readiness;
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_ALERT) ctrlSetTextColor _color_readiness;

    private _color_reputation = [0.8,0.8,0.8,1];
    if (([] call KPLIB_fnc_civilian_getReputation) >= 25) then {_color_reputation = [0,0.7,0,1]};
    if (([] call KPLIB_fnc_civilian_getReputation) <= -25) then {_color_reputation = [0.7,0,0,1]};

    (_overlay displayCtrl IDC_OVERLAY_RSC_PIC_CIVREP) ctrlSetTextColor _color_reputation;
    (_overlay displayCtrl IDC_OVERLAY_RSC_LABEL_CIVREP) ctrlSetTextColor _color_reputation;

};

{
    (_overlay displayCtrl _x) ctrlShow true;
} forEach OVERLAY_RSC_IDCS;

true
