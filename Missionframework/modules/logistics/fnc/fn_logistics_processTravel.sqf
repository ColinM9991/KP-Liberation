/*
    File: fn_logistics_processTravel.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Advances a convoy that is on the road. It can be ambushed on the way, which destroys it. When
        it arrives, it gets the time it needs to unload and load.

    Parameter(s):
        _convoy - Convoy entry, changed in place [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]]
];

_convoy params ["", "_trucks", "", "", "_cargoA", "_cargoB", "_loaded", "_status", "_time"];

if (_time > 1) exitWith {
    if ([_convoy] call KPLIB_fnc_logistics_tryAmbush) then {
        [_convoy, false] call KPLIB_fnc_logistics_resetConvoy;
    } else {
        _convoy set [CONVOY_TIME, _time - 1];
    };
};

private _isAtB = _status == STATUS_TO_B;
private _loadingTime = ([[_cargoA, _cargoB] select _isAtB] call KPLIB_fnc_logistics_getLoadingTime) min _trucks;
private _unloadingTime = [_loaded] call KPLIB_fnc_logistics_getLoadingTime;

_convoy set [CONVOY_STATUS, [STATUS_AT_A, STATUS_AT_B] select _isAtB];
_convoy set [CONVOY_TIME, _loadingTime + _unloadingTime + 1];
