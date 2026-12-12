/*
    File: fn_enemy_spawnVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns a crewed enemy vehicle. Helicopters spawn in the air. The vehicle takes no damage until
        it has settled.

    Parameter(s):
        _position - Position to spawn at or around [ARRAY, defaults to [0, 0, 0]]
        _class - Vehicle class [STRING, defaults to ""]
        _precise - Spawn exactly at the position instead of a free spot around it [BOOL, defaults to false]
        _randomDirection - Face a random direction [BOOL, defaults to true]

    Returns:
        Vehicle, objNull when it could not be placed [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_class", "", [""]],
    ["_precise", false, [false]],
    ["_randomDirection", true, [false]]
];

if (_position isEqualTo [0, 0, 0] || {_class isEqualTo ""}) exitWith {objNull};

private _spawnPosition = _position;

if (!_precise) then {
    _spawnPosition = [];

    for "_attempt" from 1 to VEHICLE_SPAWN_ATTEMPTS do {
        _spawnPosition = (_position getPos [random 150, random 360]) findEmptyPosition [10, 100, _class];

        if (_spawnPosition isNotEqualTo []) exitWith {};
    };
};

if (_spawnPosition isEqualTo []) exitWith {
    [format ["Couldn't find spawn position for %1 around position %2", _class, _position], "WARNING"] call KPLIB_fnc_core_log;
    objNull
};

private _vehicle = objNull;

if (_class in KPLIB_o_helicopters) then {
    _vehicle = createVehicle [_class, _spawnPosition, [], 0, "FLY"];
    _vehicle flyInHeight (80 + random 120);
    _vehicle allowDamage false;
} else {
    _vehicle = createVehicle [_class, _spawnPosition, [], 0, "NONE"];
    _vehicle allowDamage false;
    _vehicle allowCrewInImmobile (random 100 < KPLIB_param_allowEnemiesInImmobile);

    if (_randomDirection) then {
        _vehicle setDir (random 360);
    };

    _vehicle setPos _spawnPosition;
    _vehicle setVectorUp (surfaceNormal (getPosATL _vehicle));
};

[_vehicle] call KPLIB_fnc_core_clearCargo;
[_vehicle] call KPLIB_fnc_core_addObjectInit;

if (_class in KPLIB_o_militiaVehicles) then {
    [_vehicle] call KPLIB_fnc_enemy_spawnMilitiaCrew;
} else {
    (units (createVehicleCrew _vehicle)) joinSilent (createGroup [KPLIB_side_enemy, true]);
};

[{
    _this allowDamage true;
    _this setDamage 0;
}, _vehicle, VEHICLE_SPAWN_PROTECTION] call CBA_fnc_waitAndExecute;

_vehicle
