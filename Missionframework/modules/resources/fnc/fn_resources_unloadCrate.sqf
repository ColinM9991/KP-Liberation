/*
    File: fn_resources_unloadCrate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Takes the last stored crate of a resource off a storage area, puts it on the next free spot
        behind the storage and closes the gap it leaves.

    Parameter(s):
        _class     - Classname of the crate to unload [STRING, defaults to ""]
        _storage   - Storage area [OBJECT, defaults to objNull]
        _update    - Recalculate the resources when it is a sector storage [BOOL, defaults to false]

    Returns:
        Crate was unloaded [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_class", "", [""]],
    ["_storage", objNull, [objNull]],
    ["_update", false, [false]]
];

private _stored = attachedObjects _storage;
private _newestFirst = +_stored;
reverse _newestFirst;

private _index = _newestFirst findIf {typeOf _x == _class};

if (_index isEqualTo -1) exitWith {false};

private _crate = _newestFirst select _index;
_stored = _stored - [_crate];

([_storage] call KPLIB_fnc_resources_getStoragePositions) params ["_positions", "_unloadDistance"];

private _direction = (getDir _storage) - 180;
private _slot = 0;
private _position = _storage getPos [_unloadDistance, _direction];

while {_slot < STORAGE_UNLOAD_MAX_SLOTS && {(nearestObjects [_position, KPLIB_crates, 1]) isNotEqualTo []}} do {
    _slot = _slot + 1;
    _position = _storage getPos [_unloadDistance + _slot * STORAGE_UNLOAD_SPACING, _direction];
};

detach _crate;
[_crate, true] call KPLIB_fnc_core_clearCargo;
_crate setPos _position;

["KPLIB_resources_event_crateLooseChanged", [_crate, true]] call CBA_fnc_globalEvent;

{
    (_positions select _forEachIndex) params ["_offsetX", "_offsetY"];

    detach _x;
    _x attachTo [_storage, [_offsetX, _offsetY, [typeOf _x] call KPLIB_fnc_resources_getCrateHeight]];
} forEach _stored;

if (_update && {(_storage getVariable ["KPLIB_storage_type", -1]) isEqualTo STORAGE_TYPE_SECTOR}) then {
    ["KPLIB_resources_event_storageChanged", []] call CBA_fnc_serverEvent;
};

true
