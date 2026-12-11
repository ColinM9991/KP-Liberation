/*
    File: fn_command_initAssignedZeus.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Prepares the Zeus module the server assigned to the local player: sector locations are drawn in the Zeus interface,
        placed objects are handled and an unlimited Zeus gets every addon activated.

    Parameter(s):
        _zeus - Assigned Zeus module [OBJECT, defaults to objNull]
        _limited - True for a limited Zeus [BOOL, defaults to false]

    Returns:
        Nothing
*/

params [
    ["_zeus", objNull, [objNull]],
    ["_limited", false, [true]]
];

if !(_zeus getVariable ["KPLIB_command_initialized", false]) then {
    _zeus setVariable ["KPLIB_command_initialized", true];

    [_zeus] call BIS_fnc_drawCuratorLocations;

    _zeus addEventHandler ["CuratorObjectPlaced", {
        params ["", "_object"];

        [_object] call KPLIB_fnc_command_handlePlacedZeusObject;
    }];
};

if (_limited) exitWith {};

private _addons = ("true" configClasses (configFile >> "CfgPatches")) apply {configName _x};

["KPLIB_command_event_zeusAddonsRequested", [_zeus, _addons]] call CBA_fnc_serverEvent;
