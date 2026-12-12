/*
    File: fn_logistics_openConvoys.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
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
private _map = _display displayCtrl CONVOYS_IDC_MAP;

ctrlMapAnimClear _map;

(_display displayCtrl CONVOYS_IDC_LIST) ctrlAddEventHandler ["LBSelChanged", {
    [] call KPLIB_fnc_logistics_showConvoy;
}];
_map ctrlAddEventHandler ["Draw", {
    params ["_map"];

    private _convoy = (ctrlParent _map) getVariable ["KPLIB_logistics_convoy", []];

    if (_convoy isEqualTo []) exitWith {};

    _convoy params ["", "", "_positionA", "_positionB", "", "", "", "_status"];

    if (_positionA isEqualTo CONVOY_NO_POSITION || {_positionB isEqualTo CONVOY_NO_POSITION}) exitWith {};

    _map drawLine [_positionA, _positionB, CONVOYS_ROUTE_COLOR];
    _map drawIcon [UI_ICON_SUPPLIES, UI_RGBA_WHITE, _positionA, CONVOYS_ICON_SIZE, CONVOYS_ICON_SIZE, 0, "A", 2];
    _map drawIcon [UI_ICON_SUPPLIES, UI_RGBA_WHITE, _positionB, CONVOYS_ICON_SIZE, CONVOYS_ICON_SIZE, 0, "B", 2];

    private _position = switch (_status) do {
        case STATUS_TO_B;
        case STATUS_TO_A: {[_convoy] call KPLIB_fnc_logistics_getConvoyPosition};
        case STATUS_AT_B: {_positionB};
        case STATUS_STANDBY: {[]};
        default {_positionA};
    };

    if (_position isNotEqualTo []) then {
        _map drawIcon [UI_ICON_TRUCK, UI_RGBA_ACTIVE, _position, CONVOYS_ICON_SIZE, CONVOYS_ICON_SIZE, 0, "", 2];
    };
}];
_display displayAddEventHandler ["Unload", {
    "spawn_marker" setMarkerPosLocal markers_reset;
}];

[] call KPLIB_fnc_logistics_updateConvoyList;
