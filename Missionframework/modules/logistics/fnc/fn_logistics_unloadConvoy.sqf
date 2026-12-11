/*
    File: fn_logistics_unloadConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Unloads up to three crates of a convoy's cargo into the storage areas at a position and takes
        one update off its time. Flags the convoy when there is no storage space.

    Parameter(s):
        _convoy - Convoy entry, changed in place [ARRAY, defaults to []]
        _position - Position the convoy stands at [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Cargo was unloaded [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]],
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _storages = nearestObjects [_position, [KPLIB_b_smallStorage, KPLIB_b_largeStorage], CONVOY_STORAGE_RADIUS];
private _loaded = +(_convoy select CONVOY_LOADED);
private _crates = CONVOY_CRATES_PER_TICK min ([_loaded] call KPLIB_fnc_logistics_getCrateCount);

if (_storages isEqualTo [] || {([_storages] call KPLIB_fnc_resources_getStorageSpace) < _crates}) exitWith {
    _convoy set [CONVOY_FLAG, FLAG_NO_SPACE];

    false
};

private _unloaded = [0, 0, 0];
private _resource = 0;

while {_crates > 0} do {
    private _amount = CRATE_CAPACITY min (_loaded select _resource);

    if (_amount > 0) then {
        _loaded set [_resource, (_loaded select _resource) - _amount];
        _unloaded set [_resource, (_unloaded select _resource) + _amount];
        _crates = _crates - 1;
    };

    _resource = (_resource + 1) % 3;
};

[_storages, _unloaded] call KPLIB_fnc_resources_storeResources;
[] call KPLIB_fnc_resources_update;

_convoy set [CONVOY_LOADED, _loaded];
_convoy set [CONVOY_TIME, (_convoy select CONVOY_TIME) - 1];

true
