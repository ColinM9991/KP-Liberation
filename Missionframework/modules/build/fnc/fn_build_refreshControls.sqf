/*
    File: fn_build_refreshControls.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        Fills the controls overlay from the keys bound in defines.hpp, for the current build mode.
    
    Parameter(s):
        None
    
    Returns:
        Nothing
*/

#include "..\ui\defines.hpp"
#include "..\defines.hpp"

private _display = GVAR(display);
if (isNull _display) exitWith {};

private _getKeyName = {
    ((keyName _this) splitString """") joinString ""
};

private _mouse = localize "STR_BUILD_KEY_LMB";
private _ctrl = (DIK_LCONTROL call _getKeyName) regexReplace ["^Left ", ""];
private _shift = (DIK_LSHIFT call _getKeyName) regexReplace ["^Left ", ""];
private _alt = (DIK_LMENU call _getKeyName) regexReplace ["^Left ", ""];

private _controls = [
    [_mouse, "STR_BUILD_CONTROL_PLACE"],
    [format ["%1 + %2", _shift, _mouse], "STR_BUILD_CONTROL_ROTATE"],
    [format ["%1 + %2", _alt, _mouse], "STR_BUILD_CONTROL_ELEVATE"]
];

if (GVAR(isSingleBuild)) then {
    _controls pushBack [format ["%1 / %2", BUILD_KEY_CONFIRM call _getKeyName, BUILD_KEY_CONFIRM_ALT call _getKeyName], "STR_BUILD_CONTROL_CONFIRM"];
} else {
    _controls append [
        [format ["%1 + %2", _ctrl, _mouse], "STR_BUILD_CONTROL_REPEAT"],
        [BUILD_KEY_REMOVE call _getKeyName, "STR_BUILD_CONTROL_REMOVE"],
        [format ["%1 + %2", _ctrl, BUILD_KEY_REMOVE call _getKeyName], "STR_BUILD_CONTROL_CLONE"]
    ];
};

_controls append [
    [BUILD_KEY_VECTOR call _getKeyName, "STR_BUILD_CONTROL_VECTOR"],
    [BUILD_KEY_NVG call _getKeyName, "STR_BUILD_CONTROL_NVG"],
    [BUILD_KEY_CANCEL call _getKeyName, "STR_BUILD_CONTROL_CANCEL"]
];

private _keys = _display displayCtrl BUILD_CONTROLS_INFORMATION;
private _labels = _display displayCtrl BUILD_CONTROLS_LABELS;
private _background = _display displayCtrl BUILD_CONTROLS_BACKGROUND;

_keys ctrlSetStructuredText parseText ((_controls apply {format ["<t color='#ffd966'>%1</t>", _x select 0]}) joinString "<br/>");
_labels ctrlSetStructuredText parseText ((_controls apply {localize (_x select 1)}) joinString "<br/>");

private _height = ctrlTextHeight _keys;
(ctrlPosition _background) params ["", "_y", "", "_h"];
private _top = _y + _h - _height - 2 * BUILD_CONTROLS_PADDING;

{
    _x ctrlSetPositionY (_top + BUILD_CONTROLS_PADDING);
    _x ctrlSetPositionH _height;
    _x ctrlCommit 0;
} forEach [_keys, _labels];

_background ctrlSetPositionY _top;
_background ctrlSetPositionH (_height + 2 * BUILD_CONTROLS_PADDING);
_background ctrlCommit 0;
