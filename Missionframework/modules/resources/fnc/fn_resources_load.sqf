/*
    File: fn_resources_load.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_persistence_event_load handler. Restores the production sites and their facilities and respawns the sector storages with their crates.

    Parameter(s):
        _data - Save data [HASHMAP, defaults to empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

private _production = _data getOrDefault ["production", []];
private _markers = _data getOrDefault ["productionMarkers", []];

PSVAR(production, _production);
PSVAR(productionMarkers, _markers);

{
    private _storageData = _x select PRODUCTION_STORAGE;

    if (count _storageData == 3) then {
        _storageData params ["_pos", "_dir", "_vecUp"];

        private _storage = createVehicle [KPLIB_b_smallStorage, _pos, [], 0, "CAN_COLLIDE"];
        _storage setDir _dir;
        _storage setVectorUp _vecUp;
        _storage setPosATL _pos;
        _storage setVariable ["KPLIB_storage_type", STORAGE_TYPE_SECTOR, true];

        [floor (_x select PRODUCTION_SUPPLIES), floor (_x select PRODUCTION_AMMO), floor (_x select PRODUCTION_FUEL), _storage] call KPLIB_fnc_fillStorage;
    };
} forEach _production;

["Saved sector storages placed and filled", "SAVE"] call KPLIB_fnc_core_log;
