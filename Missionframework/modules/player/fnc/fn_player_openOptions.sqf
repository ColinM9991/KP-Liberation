/*
    File: fn_player_openOptions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the player options dialog and fills it with the current options, the rank data of KP Ranks and
        the list of groups. The group list refreshes while the dialog is open.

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
    _x params ["_idc", "_valueIdc", "_name", "_minimum", "_maximum", "_step", "_scale"];

    private _control = _display displayCtrl _idc;
    private _valueControl = _display displayCtrl _valueIdc;
    private _value = round ((_options get _name) / _scale);

    _control setVariable ["KPLIB_valueControl", _valueControl];
    _control sliderSetRange [_minimum, _maximum];
    _control sliderSetSpeed [_step, _step];
    _control sliderSetPosition _value;
    _control ctrlAddEventHandler ["SliderPosChanged", {
        params ["_control", "_value"];

        (_control getVariable "KPLIB_valueControl") ctrlSetText format ["%1%2", round _value, "%"];
    }];
    _valueControl ctrlSetText format ["%1%2", _value, "%"];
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
