/*
    File: fn_player_updateEndScreen.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Per frame handler of the end screen. Works through its steps: waiting, typing a line one
        character at a time and clearing the page. Ends the cinematic when the dialog is closed.

    Parameter(s):
        _arguments - Remaining steps, time the next step may run and typed characters [ARRAY]
        _handle    - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["_arguments", "_handle"];
_arguments params ["_steps", "_readyAt", "_typed"];

if (!dialog) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
    [] call KPLIB_fnc_player_stopCinematic;
};

if (_steps isEqualTo [] || {diag_tickTime < _readyAt}) exitWith {};

(_steps select 0) params ["_type", ["_value", 0], ["_text", ""]];

switch (_type) do {
    case "wait": {
        _steps deleteAt 0;
        _arguments set [1, diag_tickTime + _value];
    };
    case "clear": {
        _steps deleteAt 0;
        {
            ctrlSetText [_x, ""];
        } forEach END_SCREEN_IDCS_LINES;
    };
    case "type": {
        private _characters = toArray _text;
        private _isDone = _typed >= count _characters;
        private _caret = ["", "_"] select (_typed % 2 == 0 && {!_isDone});

        ctrlSetText [_value, toString (_characters select [0, _typed]) + _caret];
        _arguments set [2, [_typed + 1, 0] select _isDone];

        if (_isDone) then {
            _steps deleteAt 0;
        };
    };
};
