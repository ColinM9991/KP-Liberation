/*
    File: fn_player_updateTutorialTasks.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Completes the object tasks of the current commander tutorial step whose goal has been
        reached: a crate that was stored, a prisoner that was taken or a civilian that was healed.

    Parameter(s):
        _this - Tutorial namespace [LOCATION]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _pending = _this getVariable "pending";

private _completed = _pending select {
    _x params ["", "_object", "_kind"];

    switch (_kind) do {
        case "crate": {isNull _object || {toLower (typeOf (attachedTo _object)) in KPLIB_storageBuildings}};
        case "prisoner": {!(alive _object && {captive _object})};
        case "wounded": {!(alive _object && {damage _object > TUTORIAL_WOUNDED_DAMAGE})};
        default {true};
    }
};

{
    _x params ["_task", "", "_kind"];

    [_task, "SUCCEEDED", _kind isNotEqualTo "crate"] call BIS_fnc_taskSetState;
} forEach _completed;

_this setVariable ["pending", _pending - _completed];
