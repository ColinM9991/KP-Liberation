/*
    File: fn_player_toggleViewFactor.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts or stops the adjustment of the view distance by frame rate.
        Stopping it restores the full view distance.

    Parameter(s):
        _enabled - Whether the adjustment should run [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_enabled", false, [false]]
];

private _handler = GVAR(viewFactorHandler);

if (_enabled isEqualTo (_handler >= 0)) exitWith {};

if (_enabled) then {
    _handler = [KPLIB_fnc_player_updateViewFactor, VIEW_FACTOR_INTERVAL] call CBA_fnc_addPerFrameHandler;
} else {
    [_handler] call CBA_fnc_removePerFrameHandler;
    _handler = -1;
};

SVAR(viewFactorHandler, _handler);
SVAR(viewFactor, 1);
SVAR(viewFactorLow, 0);
SVAR(viewFactorHigh, 0);
