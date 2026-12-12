/*
    File: fn_core_spawnCrew.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns a driver, a gunner and a commander for a vehicle one at a time and removes those without a seat.

    Parameter(s):
        _vehicle - Vehicle to crew [OBJECT, defaults to objNull]
        _group - Group the crew joins [GROUP, defaults to grpNull]
        _classes - Unit classes in the order driver, gunner, commander [ARRAY, defaults to []]
        _onDone - Code run when the crew is seated with [group, vehicle, arguments] [CODE, defaults to {}]
        _arguments - Arguments handed to the code [ANY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_vehicle", objNull, [objNull]],
    ["_group", grpNull, [grpNull]],
    ["_classes", [], [[]]],
    ["_onDone", {}, [{}]],
    ["_arguments", []]
];

private _position = getPosATL _vehicle;

[_group, _classes apply {[_x, _position]}, {
    params ["_unit", "_arguments", "_index"];
    _arguments params ["_vehicle"];

    switch (_index) do {
        case 0: {
            _unit moveInDriver _vehicle;
        };
        case 1: {
            _unit moveInGunner _vehicle;
        };
        case 2: {
            _unit moveInCommander _vehicle;
        };
    };
}, {
    params ["_group", "_arguments"];
    _arguments params ["_vehicle", "_onDone", "_callbackArguments"];

    {
        deleteVehicle _x;
    } forEach ((units _group) select {isNull objectParent _x});

    [_group, _vehicle, _callbackArguments] call _onDone;
}, [_vehicle, _onDone, _arguments]] call KPLIB_fnc_core_spawnUnits;
