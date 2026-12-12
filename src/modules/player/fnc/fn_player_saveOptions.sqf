/*
    File: fn_player_saveOptions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reads the options from the player options dialog, saves them to the profile, applies them and closes
        the dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _display = findDisplay OPTIONS_IDD;
private _options = GVAR(options);

{
    _x params ["_idc", "_name", "_minimum", "_maximum"];

    private _value = round parseNumber ctrlText (_display displayCtrl _idc);

    _options set [_name, (_value max _minimum) min _maximum];
} forEach OPTIONS_EDITS;

{
    _x params ["_idc", "_name"];

    _options set [_name, (lbCurSel (_display displayCtrl _idc)) max 0];
} forEach OPTIONS_COMBOS;

{
    _x params ["_idc", "", "_name", "", "", "", "_scale"];

    _options set [_name, (round sliderPosition (_display displayCtrl _idc)) * _scale];
} forEach OPTIONS_SLIDERS;

{
    _x params ["_idc", "_name"];

    _options set [_name, cbChecked (_display displayCtrl _idc)];
} forEach OPTIONS_CHECKBOXES;

profileNamespace setVariable [OPTIONS_PROFILE_KEY, (keys _options) apply {[_x, _options get _x]}];
saveProfileNamespace;

[] call KPLIB_fnc_player_applyOptions;

closeDialog 0;
