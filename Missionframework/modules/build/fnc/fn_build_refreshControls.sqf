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
private _ctrl = DIK_LCONTROL call _getKeyName;
private _shift = DIK_LSHIFT call _getKeyName;
private _alt = DIK_LMENU call _getKeyName;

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

private _width = selectMax (_controls apply {count (_x select 0)});
private _text = (_controls apply {
    _x params ["_keys", "_label"];
    private _padding = "";
    for "_i" from (count _keys) to _width do {
        _padding = _padding + "&#160;";
    };
    format ["<t font='EtelkaMonospacePro' color='#ffd966'>%1%2</t> %3", _keys, _padding, localize _label]
}) joinString "<br/>";

(_display displayCtrl BUILD_CONTROLS_INFORMATION) ctrlSetStructuredText parseText _text;
