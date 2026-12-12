/*
    File: fn_logistics_abortConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Calls off a convoy. It turns around if it is on the road, unloads what it carries and then goes
        back on standby.

    Parameter(s):
        _index - Index of the convoy [NUMBER, defaults to -1]
        _player - Player who asked for it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_index", -1, [0]],
    ["_player", objNull, [objNull]]
];

private _convoys = +PGVAR(convoys, []);
private _convoy = [_convoys, _index, []] call KPLIB_fnc_core_selectOrDefault;

if (_convoy isEqualTo []) exitWith {};

private _status = _convoy select CONVOY_STATUS;

if (_status in [STATUS_STANDBY, STATUS_ABORT_A, STATUS_ABORT_B]) exitWith {
    ["KPLIB_core_event_hintRequested", ["STR_LOGISTIC_STANDBY_ERROR", []], _player] call CBA_fnc_targetEvent;
};

private _time = ([_convoy select CONVOY_LOADED] call KPLIB_fnc_logistics_getLoadingTime) + 1;

if (_status in [STATUS_TO_A, STATUS_TO_B]) then {
    _time = _time + ([_convoy] call KPLIB_fnc_logistics_getTravelTime) - (_convoy select CONVOY_TIME);
};

_convoy set [CONVOY_STATUS, [STATUS_ABORT_B, STATUS_ABORT_A] select (_status in [STATUS_AT_A, STATUS_TO_B])];
_convoy set [CONVOY_TIME, _time];
_convoy set [CONVOY_FLAG, FLAG_UNLOAD];

[_convoys] call KPLIB_fnc_logistics_setConvoys;
