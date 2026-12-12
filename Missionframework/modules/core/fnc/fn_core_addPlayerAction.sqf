/*
    File: fn_core_addPlayerAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a Liberation scroll menu action to a player unit and can offer a key binding for it.

    Parameter(s):
        _player     - Player unit [OBJECT, defaults to objNull]
        _id         - Unique name of the action [STRING, defaults to ""]
        _title      - Localized title [STRING, defaults to ""]
        _code       - Code to run, gets the addAction arguments [CODE, defaults to {}]
        _condition  - addAction condition [STRING, defaults to "true"]
        _priority   - Scroll menu priority [NUMBER, defaults to 0]
        _color      - Scroll menu title colour [STRING, defaults to "#FFFF00"]
        _icon       - Icon path [STRING, defaults to ""]
        _arguments  - Arguments for the code [ANY, defaults to []]
        _hasKeybind - Offer a key binding for the action [BOOL, defaults to false]
        _showWindow - Show the action in the centre of the screen [BOOL, defaults to false]
        _hideOnUse  - Close the scroll menu on use [BOOL, defaults to true]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]],
    ["_id", "", [""]],
    ["_title", "", [""]],
    ["_code", {}, [{}]],
    ["_condition", "true", [""]],
    ["_priority", 0, [0]],
    ["_color", ACTION_COLOR, [""]],
    ["_icon", "", [""]],
    ["_arguments", []],
    ["_hasKeybind", false, [false]],
    ["_showWindow", false, [false]],
    ["_hideOnUse", true, [true]]
];

if (isNull _player || {_id isEqualTo ""}) exitWith {};

private _image = ["", format [" <img size='2' image='%1'/>", _icon]] select (_icon isNotEqualTo "");

_player addAction [
    format ["<t color='%1'>%2</t>%3", _color, _title, _image],
    _code,
    _arguments,
    _priority,
    _showWindow,
    _hideOnUse,
    "",
    _condition
];

private _actions = GVAR(playerActions);

if (_id in _actions) exitWith {};

private _conditionCode = compile format ["private _originalTarget = _this select 0; private _target = _originalTarget; %1", _condition];

_actions set [_id, [_code, _arguments, _conditionCode]];

if (_hasKeybind) then {
    private _keyCode = compile format ["['%1'] call KPLIB_fnc_core_runPlayerAction; true", _id];

    [SETTINGS_CATEGORY, format ["KPLIB_action_%1", _id], _title, _keyCode, {}] call CBA_fnc_addKeybind;
};
