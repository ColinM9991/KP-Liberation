/*
    File: fn_player_openOptions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the player options dialog.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


createDialog "KPLIB_player_options";

private _display = findDisplay OPTIONS_IDD;
private _options = GVAR(options);

[_display] call KPLIB_fnc_player_showRankData;
[_display, 0] call KPLIB_fnc_player_showOptionsTab;

{
    _x params ["_idc", "_name"];

    (_display displayCtrl _idc) ctrlSetText str round (_options get _name);
} forEach OPTIONS_EDITS;

{
    _x params ["_idc", "_name", "_entries"];

    private _control = _display displayCtrl _idc;

    {
        _control lbAdd localize _x;
    } forEach _entries;
    _control lbSetCurSel (_options get _name);
} forEach OPTIONS_COMBOS;

{
    _x params ["_idc", "_valueIdc", "_name", "_minimum", "_maximum", "_step", "_scale", "_format"];

    private _control = _display displayCtrl _idc;
    private _valueControl = _display displayCtrl _valueIdc;
    private _value = round ((_options get _name) / _scale);

    _control setVariable ["KPLIB_valueControl", _valueControl];
    _control setVariable ["KPLIB_valueFormat", _format];
    _control sliderSetRange [_minimum, _maximum];
    _control sliderSetSpeed [_step, _step];
    _control sliderSetPosition _value;
    _control ctrlAddEventHandler ["SliderPosChanged", {
        params ["_control", "_value"];

        (_control getVariable "KPLIB_valueControl") ctrlSetText format [_control getVariable "KPLIB_valueFormat", round _value, "%"];
    }];
    _valueControl ctrlSetText format [_format, _value, "%"];
} forEach OPTIONS_SLIDERS;

{
    _x params ["_idc", "_name"];

    private _control = _display displayCtrl _idc;

    _control cbSetChecked (_options get _name);
    _control ctrlEnable KPLIB_param_mapMarkers;

    if (!KPLIB_param_mapMarkers) then {
        _control ctrlSetTooltip localize "STR_GREUH_DISABLED";
    };
} forEach OPTIONS_CHECKBOXES;

SVAR(optionsSignature, []);
SVAR(optionsGroup, grpNull);
[] call KPLIB_fnc_player_updateOptionsGroups;

private _handler = [{
    [] call KPLIB_fnc_player_updateOptionsGroups;
}, OPTIONS_REFRESH_INTERVAL] call CBA_fnc_addPerFrameHandler;

SVAR(optionsHandler, _handler);

_display displayAddEventHandler ["Unload", {
    [GVAR(optionsHandler)] call CBA_fnc_removePerFrameHandler;
}];
