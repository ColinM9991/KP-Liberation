/*
    File: fn_resources_takeResources.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes the given resources from the crates stored in the given storage areas, newest crates
        first, and closes the gaps left in each storage area.

    Parameter(s):
        _storages - Storage areas [ARRAY, defaults to []]
        _resources - [supplies, ammo, fuel] to remove [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Resources that could not be removed as [supplies, ammo, fuel] [ARRAY]
*/

params [
    ["_storages", [], [[]]],
    ["_resources", [0, 0, 0], [[]], 3]
];

private _remaining = +_resources;

{
    private _storage = _x;
    private _crates = attachedObjects _storage;

    reverse _crates;

    {
        private _resource = KPLIB_crates find (typeOf _x);

        if (_resource == -1) then {continue};

        private _needed = _remaining select _resource;

        if (_needed > 0) then {
            private _value = _x getVariable ["KPLIB_crate_value", 0];

            if (_value > _needed) then {
                _x setVariable ["KPLIB_crate_value", _value - _needed, true];
                _remaining set [_resource, 0];
            } else {
                detach _x;
                deleteVehicle _x;
                _remaining set [_resource, _needed - _value];
            };
        };
    } forEach _crates;

    ([_storage] call KPLIB_fnc_resources_getStoragePositions) params ["_positions"];

    {
        (_positions select _forEachIndex) params ["_posX", "_posY"];

        detach _x;
        _x attachTo [_storage, [_posX, _posY, [typeOf _x] call KPLIB_fnc_resources_getCrateHeight]];
    } forEach attachedObjects _storage;

    if (_remaining isEqualTo [0, 0, 0]) then {break};
} forEach _storages;

[] call KPLIB_fnc_resources_requestUpdate;

_remaining
