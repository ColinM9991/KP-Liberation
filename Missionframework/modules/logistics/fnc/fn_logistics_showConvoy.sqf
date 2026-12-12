/*
    File: fn_logistics_showConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the convoy selected in the open logistic convoy dialog and enables the controls that fit
        its state.

    Parameter(s):
        _convoys - Convoy entries [ARRAY, defaults to the current convoys]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_convoys", [] call KPLIB_fnc_logistics_getConvoys, [[]]]
];

private _display = findDisplay CONVOYS_IDD;

if (isNull _display) exitWith {};

private _convoy = [_convoys, lnbCurSelRow (_display displayCtrl CONVOYS_IDC_LIST), []] call KPLIB_fnc_core_selectOrDefault;
private _hasConvoy = _convoy isNotEqualTo [];

_convoy params [
    ["_name", ""],
    ["_trucks", 0],
    ["_positionA", CONVOY_NO_POSITION],
    ["_positionB", CONVOY_NO_POSITION],
    ["_cargoA", CONVOY_NO_RESOURCES],
    ["_cargoB", CONVOY_NO_RESOURCES],
    ["_loaded", CONVOY_NO_RESOURCES],
    ["_status", STATUS_STANDBY],
    ["_time", CONVOY_NO_TIME],
    ["_flag", FLAG_UNLOAD]
];

private _isStandby = _hasConvoy && {_status == STATUS_STANDBY};
private _canEdit = _isStandby && {_trucks > 0};
private _enable = {
    params ["_idcs", "_enabled"];

    {
        (_display displayCtrl _x) ctrlEnable _enabled;
    } forEach _idcs;
};

{
    (_display displayCtrl _x) ctrlShow _hasConvoy;
} forEach CONVOYS_IDCS_DETAIL;

[[CONVOYS_IDC_REMOVE], _isStandby && {_trucks <= 0}] call _enable;
[[CONVOYS_IDC_BUY], _isStandby] call _enable;
[[CONVOYS_IDC_SELL, CONVOYS_IDC_COMBO_A, CONVOYS_IDC_COMBO_B, CONVOYS_IDC_SAVE] + CONVOYS_IDCS_CARGO_A + CONVOYS_IDCS_CARGO_B, _canEdit] call _enable;
[[CONVOYS_IDC_ABORT], _status in [STATUS_AT_A, STATUS_TO_B, STATUS_AT_B, STATUS_TO_A]] call _enable;

"spawn_marker" setMarkerPosLocal markers_reset;
_display setVariable ["KPLIB_logistics_convoy", _convoy];

if (!_hasConvoy) exitWith {
    (_display displayCtrl CONVOYS_IDC_LABEL_A) ctrlShow false;
    (_display displayCtrl CONVOYS_IDC_LABEL_B) ctrlShow false;
};

(_display displayCtrl CONVOYS_IDC_NAME) ctrlSetText _name;
private _destination = CONVOYS_STATUS_DESTINATIONS select _status;
private _statusText = localize (CONVOYS_STATUS_TEXTS select _status);

(_display displayCtrl CONVOYS_IDC_STATUS) ctrlSetText ([
    format [localize "STR_LOGISTIC_SUB_TO", _statusText, _destination, _trucks],
    format [localize "STR_LOGISTIC_SUB", _statusText, _trucks]
] select (_destination isEqualTo "-"));
(_display displayCtrl CONVOYS_IDC_TRUCKS) ctrlSetText str _trucks;

private _isTravelling = _status in [STATUS_TO_A, STATUS_TO_B];
private _travelTime = [_convoy] call KPLIB_fnc_logistics_getTravelTime;

(_display displayCtrl CONVOYS_IDC_PROGRESS) progressSetPosition ([0, 1 - _time / (_travelTime max 1)] select (_isTravelling && {_time != CONVOY_NO_TIME}));

if (_status isNotEqualTo STATUS_STANDBY && {_positionA isNotEqualTo CONVOY_NO_POSITION}) then {
    private _position = switch (true) do {
        case (_isTravelling): {[_convoy] call KPLIB_fnc_logistics_getConvoyPosition};
        case (_status == STATUS_AT_B): {_positionB};
        default {_positionA};
    };
    private _map = _display displayCtrl CONVOYS_IDC_MAP;

    _map ctrlMapAnimAdd [CONVOYS_MAP_ANIMATION_TIME, CONVOYS_MAP_ZOOM, _position];
    ctrlMapAnimCommit _map;
};

private _timeControl = _display displayCtrl CONVOYS_IDC_TIME;
private _hasProblem = _time != CONVOY_NO_TIME && {_flag in [FLAG_NO_SPACE, FLAG_NO_RESOURCES]};

_timeControl ctrlSetTextColor ([CONVOYS_COLOR_NORMAL, CONVOYS_COLOR_PROBLEM] select _hasProblem);
_timeControl ctrlSetText (switch (true) do {
    case (_time == CONVOY_NO_TIME): {"-"};
    case (_flag == FLAG_NO_SPACE): {localize "STR_LOGISTIC_NOSPACE"};
    case (_flag == FLAG_NO_RESOURCES): {localize "STR_LOGISTIC_NORESSOURCES"};
    default {format [localize "STR_PRODUCTION_MINUTES", _time]};
});

private _destinations = [] call KPLIB_fnc_logistics_getDestinations;

SVAR(convoyDestinations, _destinations);

{
    _x params ["_comboIdc", "_labelIdc", "_cargoIdcs", "_position", "_cargo"];

    private _combo = _display displayCtrl _comboIdc;
    private _label = _display displayCtrl _labelIdc;
    private _hasPosition = _position isNotEqualTo CONVOY_NO_POSITION;

    lbClear _combo;

    {
        _x params ["_destinationName", "", "_supplies", "_ammo", "_fuel"];

        private _row = _combo lbAdd _destinationName;
        _combo lbSetTextRight [_row, format ["%1 / %2 / %3", _supplies, _ammo, _fuel]];
    } forEach _destinations;

    _combo ctrlShow !_hasPosition;
    _label ctrlShow _hasPosition;

    if (_hasPosition) then {
        private _destination = [_destinations, _destinations findIf {((_x select 1) distance2D _position) < CONVOY_SAME_PLACE_RADIUS}, []] call KPLIB_fnc_core_selectOrDefault;

        _label ctrlSetText (_destination param [0, ""]);
    };

    {
        (_display displayCtrl _x) ctrlSetText str (_cargo select _forEachIndex);
    } forEach _cargoIdcs;
} forEach [
    [CONVOYS_IDC_COMBO_A, CONVOYS_IDC_LABEL_A, CONVOYS_IDCS_CARGO_A, _positionA, _cargoA],
    [CONVOYS_IDC_COMBO_B, CONVOYS_IDC_LABEL_B, CONVOYS_IDCS_CARGO_B, _positionB, _cargoB]
];

{
    (_display displayCtrl _x) ctrlSetText str (_loaded select _forEachIndex);
} forEach CONVOYS_IDCS_LOADED;
