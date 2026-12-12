/*
    File: fn_fob_loadObjects.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the saved buildings and vehicles, mines and AI groups of the FOBs. Objects whose
        classname is no longer in the presets are skipped. Objects spawn without simulation and damage,
        which are restored once all are placed.

    Parameter(s):
        _data - Save data [HASHMAP, defaults to empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

private _classes = createHashMapFromArray ((
    [toLower KPLIB_b_fobBuilding, toLower KPLIB_b_potato01] + KPLIB_b_deco_classes + KPLIB_b_allVeh_classes + KPLIB_o_allVeh_classes + KPLIB_c_vehicles
) apply {[_x, true]});
SVAR(savedClasses, _classes);

private _objects = [];
{
    _x params ["_class", "_position", "_vectorDir", "_vectorUp", ["_hasCrew", false]];

    if (toLower _class in _classes) then {
        private _object = createVehicle [_class, _position, [], 0, "CAN_COLLIDE"];
        _object allowDamage false;
        _object enableSimulation false;
        _object setPosWorld _position;
        _object setVectorDirAndUp [_vectorDir, _vectorUp];
        _objects pushBack _object;

        [_object] call KPLIB_fnc_core_addObjectInit;

        if (toLower _class in KPLIB_o_allVeh_classes) then {
            _object setVariable ["KPLIB_captured", true, true];
        };

        if (_class in KPLIB_c_vehicles) then {
            _object setVariable ["KPLIB_seized", true, true];
        };

        [_object] call KPLIB_fnc_core_clearCargo;

        if (unitIsUAV _object || {_hasCrew}) then {
            [_object] call KPLIB_fnc_core_createPlayerCrew;
        };
    };
} forEach (_data getOrDefault ["objects", []]);

{
    _x enableSimulation true;
    _x setDamage 0;
    _x allowDamage true;
} forEach _objects;

["Saved buildings and vehicles placed", "SAVE"] call KPLIB_fnc_core_log;

{
    _x params ["_position", "_dirAndUp", "_class", "_known"];

    private _mine = createVehicle [_class, _position, [], 0];
    _mine setPosWorld _position;
    _mine setVectorDirAndUp _dirAndUp;

    if (_known) then {
        KPLIB_side_player revealMine _mine;
    };
} forEach (_data getOrDefault ["mines", []]);

["Saved mines placed", "SAVE"] call KPLIB_fnc_core_log;

{
    _x params ["_position", "_units"];

    private _group = createGroup [KPLIB_side_player, true];
    {
        [_x, [_position, _group] select (_forEachIndex > 0), _group] call KPLIB_fnc_core_createManagedUnit;
    } forEach _units;
} forEach (_data getOrDefault ["aiGroups", []]);

["Saved AI units placed", "SAVE"] call KPLIB_fnc_core_log;
