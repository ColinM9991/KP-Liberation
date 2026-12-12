/*
    File: fn_resources_storeCrate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Puts a crate on the next free position of a storage area. Tells the player when there is no
        storage or no room.

    Parameter(s):
        _crate     - Crate to store [OBJECT, defaults to objNull]
        _storage   - Storage area [OBJECT, defaults to objNull]
        _update    - Recalculate the resources when it is a sector storage [BOOL, defaults to false]

    Returns:
        Crate was stored [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_crate", objNull, [objNull]],
    ["_storage", objNull, [objNull]],
    ["_update", false, [false]]
];

([_storage] call KPLIB_fnc_resources_getStoragePositions) params ["_positions"];

private _stored = count attachedObjects _storage;

if (isNull _storage || {_stored >= count _positions}) exitWith {
    if (hasInterface) then {
        [localize "STR_BOX_CANTSTORE", STORAGE_FULL_HINT_DURATION] call KPLIB_fnc_core_showHint;
    };

    false
};

(_positions select _stored) params ["_offsetX", "_offsetY"];

[_crate, true] call KPLIB_fnc_core_clearCargo;
_crate attachTo [_storage, [_offsetX, _offsetY, [typeOf _crate] call KPLIB_fnc_resources_getCrateHeight]];

["KPLIB_resources_event_crateLooseChanged", [_crate, false]] call CBA_fnc_globalEvent;

if (_update && {(_storage getVariable ["KPLIB_storage_type", -1]) isEqualTo STORAGE_TYPE_SECTOR}) then {
    ["KPLIB_resources_event_storageChanged", []] call CBA_fnc_serverEvent;
};

true
