/*
    File: fn_player_updateViewFactor.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lowers the view distance factor when the frame rate stayed below the target of the player for
        several samples in a row, and raises it again when the frame rate stayed above the target.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _target = GVAR(options) get "targetFps";
private _factor = GVAR(viewFactor);
private _low = GVAR(viewFactorLow);
private _high = GVAR(viewFactorHigh);
private _step = VIEW_FACTOR_STEP * _factor;
private _newFactor = _factor;

if (diag_fps * (1 + VIEW_FACTOR_MARGIN) <= _target) then {
    _low = _low + 1;
    _high = 0;
} else {
    _low = 0;
    _high = [1, _high + 1] select (diag_fps * (1 - VIEW_FACTOR_MARGIN) >= _target);
};

if (_low >= VIEW_FACTOR_SAMPLES && {_factor > VIEW_FACTOR_MIN}) then {
    _low = 0;
    _newFactor = (_factor - _step) max VIEW_FACTOR_MIN;
};

if (_high >= VIEW_FACTOR_SAMPLES && {_factor < 1}) then {
    _high = 0;
    _newFactor = (_factor + _step) min 1;
};

SVAR(viewFactorLow, _low);
SVAR(viewFactorHigh, _high);

if (_newFactor isNotEqualTo _factor) then {
    SVAR(viewFactor, _newFactor);
    [] call KPLIB_fnc_player_applyViewDistance;
};
