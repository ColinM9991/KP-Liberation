/*
    File: fn_resources_openProduction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the production dialog with the production sites, their storage and what they produce.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

createDialog "liberation_production";

private _display = findDisplay PRODUCTION_IDD;

(_display displayCtrl PRODUCTION_IDC_LIST) ctrlAddEventHandler ["LBSelChanged", {
    [] call KPLIB_fnc_resources_showProductionSite;
}];
(_display displayCtrl PRODUCTION_IDC_FILTER) ctrlAddEventHandler ["EditChanged", {
    [] call KPLIB_fnc_resources_updateProductionDialog;
}];
_display displayAddEventHandler ["Unload", {
    "spawn_marker" setMarkerPosLocal markers_reset;
}];

[] call KPLIB_fnc_resources_updateProductionDialog;
