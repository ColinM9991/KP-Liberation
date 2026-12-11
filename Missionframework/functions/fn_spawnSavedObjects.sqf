/*
    File: fn_spawnSavedObjects.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the saved buildings, vehicles, mines, FOB and sector storages, AI groups and sector crates.
        Objects whose classname is no longer in the presets are skipped. Objects spawn without simulation and damage, which are restored once all are placed.

    Parameter(s):
        _data - Save data [HASHMAP, defaults to empty hashmap]

    Returns:
        Nothing
*/

params [
    ["_data", createHashMap, [createHashMap]]
];

private _createFrozen = {
    params ["_class", "_pos"];

    private _object = createVehicle [_class, _pos, [], 0, "CAN_COLLIDE"];
    _object allowDamage false;
    _object enableSimulation false;
    _object
};

private _unfreeze = {
    _this enableSimulation true;
    _this setDamage 0;
    _this allowDamage true;
};

private _spawnedObjects = [];
{
    _x params ["_class", "_pos", "_vecDir", "_vecUp", ["_hasCrew", false]];

    if ((toLower _class) in KPLIB_classnamesToSave) then {
        private _object = [_class, _pos] call _createFrozen;
        _spawnedObjects pushBack _object;

        _object setPosWorld _pos;
        _object setVectorDirAndUp [_vecDir, _vecUp];

        [_object] call KPLIB_fnc_core_addObjectInit;

        if ((toLower _class) in KPLIB_o_allVeh_classes) then {
            _object setVariable ["KPLIB_captured", true, true];
        };

        if (_class in KPLIB_c_vehicles) then {
            _object setVariable ["KPLIB_seized", true, true];
        };

        [_object] call KPLIB_fnc_core_clearCargo;

        if (unitIsUAV _object || _hasCrew) then {
            [_object] call KPLIB_fnc_forceBluforCrew;
        };
    };
} forEach (_data getOrDefault ["objects", []]);

{
    _x call _unfreeze;
} forEach _spawnedObjects;
["Saved buildings and vehicles placed", "SAVE"] call KPLIB_fnc_core_log;

{
    _x params ["_pos", "_dirAndUp", "_class", "_known"];

    private _mine = createVehicle [_class, _pos, [], 0];
    _mine setPosWorld _pos;
    _mine setVectorDirAndUp _dirAndUp;

    if (_known) then {
        KPLIB_side_player revealMine _mine;
    };
} forEach (_data getOrDefault ["mines", []]);
["Saved mines placed", "SAVE"] call KPLIB_fnc_core_log;

{
    _x params ["_class", "_pos", "_vecDir", "_vecUp", "_supply", "_ammo", "_fuel"];

    if ((toLower _class) in KPLIB_classnamesToSave) then {
        private _storage = [_class, _pos] call _createFrozen;
        _storage setPosWorld _pos;
        _storage setVectorDirAndUp [_vecDir, _vecUp];
        _storage call _unfreeze;

        _storage setVariable ["KPLIB_storage_type", 0, true];
        [floor _supply, floor _ammo, floor _fuel, _storage] call KPLIB_fnc_fillStorage;
    };
} forEach (_data getOrDefault ["storages", []]);
["Saved FOB storages placed and filled", "SAVE"] call KPLIB_fnc_core_log;

{
    private _storageData = _x select 3;

    if (count _storageData == 3) then {
        _storageData params ["_pos", "_dir", "_vecUp"];

        private _storage = [KPLIB_b_smallStorage, _pos] call _createFrozen;
        _storage setDir _dir;
        _storage setVectorUp _vecUp;
        _storage setPosATL _pos;
        _storage call _unfreeze;

        _storage setVariable ["KPLIB_storage_type", 1, true];
        [floor (_x select 9), floor (_x select 10), floor (_x select 11), _storage] call KPLIB_fnc_fillStorage;
    };
} forEach KPLIB_production;
["Saved sector storages placed and filled", "SAVE"] call KPLIB_fnc_core_log;

{
    _x params ["_spawnPos", "_units"];

    private _group = createGroup [KPLIB_side_player, true];
    {
        [_x, [_spawnPos, _group] select (_forEachIndex > 0), _group] call KPLIB_fnc_core_createManagedUnit;
    } forEach _units;
} forEach (_data getOrDefault ["aiGroups", []]);
["Saved AI units placed", "SAVE"] call KPLIB_fnc_core_log;

{
    _x call KPLIB_fnc_createCrate;
} forEach (_data getOrDefault ["crates", []]);
["Saved crates placed", "SAVE"] call KPLIB_fnc_core_log;
