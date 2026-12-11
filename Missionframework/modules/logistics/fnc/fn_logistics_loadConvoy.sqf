/*
    File: fn_logistics_loadConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Loads up to three crates of the cargo a convoy should take from the storage areas at a position
        and takes one update off its time. Flags the convoy when the resources are not there.

    Parameter(s):
        _convoy - Convoy entry, changed in place [ARRAY, defaults to []]
        _position - Position the convoy stands at [ARRAY, defaults to [0, 0, 0]]
        _cargoIndex - Index of the cargo to take in the convoy entry [NUMBER, defaults to CONVOY_CARGO_A]

    Returns:
        Cargo was loaded [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]],
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_cargoIndex", CONVOY_CARGO_A, [0]]
];

private _storages = nearestObjects [_position, [KPLIB_b_smallStorage, KPLIB_b_largeStorage], CONVOY_STORAGE_RADIUS];

if (_storages isEqualTo []) exitWith {
    _convoy set [CONVOY_FLAG, FLAG_NO_RESOURCES];

    false
};

private _available = [0, 0, 0];

{
    _available = _available vectorAdd ([_x] call KPLIB_fnc_resources_getStorageValues);
} forEach _storages;

private _wanted = _convoy select _cargoIndex;
private _crates = CONVOY_CRATES_PER_TICK min ([_wanted] call KPLIB_fnc_logistics_getCrateCount);
private _taken = [0, 0, 0];
private _picked = 0;

for "_pass" from 1 to _crates do {
    for "_resource" from 0 to 2 do {
        if (_picked >= _crates) then {break};

        private _alreadyTaken = _taken select _resource;
        private _amount = CRATE_CAPACITY min (((_wanted select _resource) min CONVOY_LOAD_LIMIT) - _alreadyTaken);

        if (_amount > 0 && {((_available select _resource) - _alreadyTaken) >= _amount}) then {
            _taken set [_resource, _alreadyTaken + _amount];
            _picked = _picked + 1;
        };
    };
};

if (_picked < _crates) exitWith {
    _convoy set [CONVOY_FLAG, FLAG_NO_RESOURCES];

    false
};

[_storages, _taken] call KPLIB_fnc_resources_takeResources;
[] call KPLIB_fnc_resources_update;

_convoy set [_cargoIndex, _wanted vectorDiff _taken];
_convoy set [CONVOY_LOADED, (_convoy select CONVOY_LOADED) vectorAdd _taken];
_convoy set [CONVOY_TIME, (_convoy select CONVOY_TIME) - 1];

true
