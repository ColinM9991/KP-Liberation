/*
    File: fn_fob_applyVehicleState.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Restores the damage, fuel, turret ammunition and cargo of a loaded vehicle or crate.

    Parameter(s):
        _object - Loaded object [OBJECT, defaults to objNull]
        _state - State from fob_getVehicleState [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_object", objNull, [objNull]],
    ["_state", [], [[]]]
];

if (isNull _object || {_state isEqualTo []}) exitWith {};

_state params [
    ["_damage", 0, [0]],
    ["_hitDamages", [], [[]]],
    ["_fuel", 1, [0]],
    ["_turretMagazines", [], [[]]],
    ["_cargo", [], [[]]]
];

_object setDamage [_damage, false];

{
    _object setHitIndex [_forEachIndex, _x, false];
} forEach _hitDamages;

_object setFuel _fuel;

if (_turretMagazines isNotEqualTo []) then {
    {
        _object removeMagazineTurret [_x select 0, _x select 1];
    } forEach (magazinesAllTurrets _object);

    {
        _object addMagazineTurret _x;
    } forEach _turretMagazines;
};

[_object, _cargo] call KPLIB_fnc_core_setCargo;
