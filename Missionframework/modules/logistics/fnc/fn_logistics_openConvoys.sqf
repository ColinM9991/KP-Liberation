/*
    File: fn_logistics_openConvoys.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the logistic convoy dialog for the local player.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

createDialog "liberation_logistic";

private _display = findDisplay CONVOYS_IDD;

ctrlMapAnimClear (_display displayCtrl CONVOYS_IDC_MAP);

(_display displayCtrl CONVOYS_IDC_LIST) ctrlAddEventHandler ["LBSelChanged", {
    [] call KPLIB_fnc_logistics_showConvoy;
}];
_display displayAddEventHandler ["Unload", {
    "spawn_marker" setMarkerPosLocal markers_reset;
}];

[] call KPLIB_fnc_logistics_updateConvoyList;
