/*
    File: fn_core_addPlayerAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a Liberation action to a player unit, as an ACE self interaction when ACE is loaded and as a scroll menu action otherwise.

    Parameter(s):
        _player     - Player unit [OBJECT, defaults to objNull]
        _id         - Unique name of the action [STRING, defaults to ""]
        _title      - Localized title [STRING, defaults to ""]
        _code       - Code to run, gets the addAction arguments [CODE, defaults to {}]
        _condition  - addAction condition [STRING, defaults to "true"]
        _priority   - Scroll menu priority [NUMBER, defaults to 0]
        _category   - Name of the ACE sub menu, "" for none [STRING, defaults to ""]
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
    ["_category", "", [""]],
    ["_color", ACTION_COLOR, [""]],
    ["_icon", "", [""]],
    ["_arguments", []],
    ["_hasKeybind", false, [false]],
    ["_showWindow", false, [false]],
    ["_hideOnUse", true, [true]]
];

if (isNull _player || {_id isEqualTo ""}) exitWith {};

private _useAce = KPLIB_ace && {isClass (configFile >> "CfgPatches" >> "ace_interact_menu")};
private _image = ["", format [" <img size='2' image='%1'/>", _icon]] select (_icon isNotEqualTo "");
private _scrollCondition = [_condition, format ["!KPLIB_param_aceInteraction && {%1}", _condition]] select _useAce;

_player addAction [
    format ["<t color='%1'>%2</t>%3", _color, _title, _image],
    _code,
    _arguments,
    _priority,
    _showWindow,
    _hideOnUse,
    "",
    _scrollCondition
];

private _actions = GVAR(playerActions);

if (_id in _actions) exitWith {};

private _conditionCode = compile format ["private _originalTarget = _this select 0; private _target = _originalTarget; %1", _condition];

_actions set [_id, [_code, _arguments, _conditionCode]];

if (_hasKeybind) then {
    private _keyCode = compile format ["['%1'] call KPLIB_fnc_core_runPlayerAction; true", _id];

    [SETTINGS_CATEGORY, format ["KPLIB_action_%1", _id], _title, _keyCode, {}] call CBA_fnc_addKeybind;
};

if (!_useAce) exitWith {};

private _nodes = GVAR(aceNodes);
private _path = ["ACE_SelfActions", ACTION_ACE_ROOT];

if !(ACTION_ACE_ROOT in _nodes) then {
    private _root = [ACTION_ACE_ROOT, localize "STR_DIARY_SUBJECT", "", {}, {KPLIB_param_aceInteraction}] call ace_interact_menu_fnc_createAction;

    ["CAManBase", 1, ["ACE_SelfActions"], _root, true] call ace_interact_menu_fnc_addActionToClass;
    _nodes pushBack ACTION_ACE_ROOT;
};

if (_category isNotEqualTo "") then {
    private _node = format ["KPLIB_category_%1", _category];

    if !(_node in _nodes) then {
        private _menuTitle = localize (format ["STR_ACTION_CATEGORY_%1", toUpper _category]);
        private _menu = [_node, _menuTitle, "", {}, {true}] call ace_interact_menu_fnc_createAction;

        ["CAManBase", 1, _path, _menu, true] call ace_interact_menu_fnc_addActionToClass;
        _nodes pushBack _node;
    };

    _path = _path + [_node];
};

private _action = [
    format ["KPLIB_action_%1", _id],
    _title,
    _icon,
    {
        params ["_target", "_caller", "_parameters"];
        _parameters params ["_code", "_arguments"];

        [_target, _caller, -1, _arguments] call _code;
    },
    {
        params ["_target", "", "_parameters"];

        [_target] call (_parameters select 2)
    },
    {},
    [_code, _arguments, _conditionCode]
] call ace_interact_menu_fnc_createAction;

["CAManBase", 1, _path, _action, true] call ace_interact_menu_fnc_addActionToClass;
