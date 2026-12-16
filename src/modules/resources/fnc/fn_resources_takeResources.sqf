/*
    File: fn_resources_takeResources.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes the given resources from the crates stored in the given storage areas, newest crates
        first. Plans deductions before changing any crate so a build can require full payment.

    Parameter(s):
        _storages - Storage areas [ARRAY, defaults to []]
        _resources - [supplies, ammo, fuel] to remove [ARRAY, defaults to [0, 0, 0]]
        _requireFull - Abort without taking anything on a shortfall [BOOL, defaults to false]

    Returns:
        Unspent request, including the full amount on an aborted payment [ARRAY]
*/

params [
    ["_storages", [], [[]]],
    ["_resources", [0, 0, 0], [[]], 3],
    ["_requireFull", false, [false]]
];

private _remaining = +_resources;
private _deductions = [];
private _repack = [];

{
    private _storage = _x;
    private _crates = attachedObjects _storage;

    reverse _crates;

    {
        private _resource = KPLIB_crates find (typeOf _x);

        if (_resource isEqualTo -1) then {
            continue;
        };

        private _needed = _remaining select _resource;

        if (_needed <= 0) then {
            continue;
        };

        private _value = _x getVariable ["KPLIB_crate_value", 0];
        private _taken = _value min _needed;

        _deductions pushBack [_x, _value - _taken];
        _remaining set [_resource, _needed - _taken];

        if (_value <= _needed) then {
            _repack pushBackUnique _storage;
        };
    } forEach _crates;

    if (_remaining isEqualTo [0, 0, 0]) exitWith {};
} forEach _storages;

if (_requireFull && {_remaining isNotEqualTo [0, 0, 0]}) exitWith {_resources};

{
    _x params ["_crate", "_value"];

    if (_value > 0) then {
        _crate setVariable ["KPLIB_crate_value", _value, true];
    } else {
        detach _crate;
        deleteVehicle _crate;
    };
} forEach _deductions;

{
    private _storage = _x;

    ([_storage] call KPLIB_fnc_resources_getStoragePositions) params ["_positions"];

    {
        (_positions select _forEachIndex) params ["_posX", "_posY"];

        detach _x;
        _x attachTo [_storage, [_posX, _posY, [typeOf _x] call KPLIB_fnc_resources_getCrateHeight]];
    } forEach attachedObjects _storage;
} forEach _repack;

[] call KPLIB_fnc_resources_requestUpdate;

_remaining
