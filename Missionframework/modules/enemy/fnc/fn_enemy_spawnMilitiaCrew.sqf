/*
    File: fn_enemy_spawnMilitiaCrew.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Crews a militia vehicle with a driver, a gunner and a commander where it has the seats.

    Parameter(s):
        _vehicle - Vehicle to crew [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_vehicle", objNull, [objNull]]
];

if (isNull _vehicle) exitWith {};

private _group = createGroup [KPLIB_side_enemy, true];
private _crew = [];

for "_member" from 1 to 3 do {
    _crew pushBack ([selectRandom KPLIB_o_militiaInfantry, getPosATL _vehicle, _group] call KPLIB_fnc_core_createManagedUnit);
};

(_crew select 0) moveInDriver _vehicle;
(_crew select 1) moveInGunner _vehicle;
(_crew select 2) moveInCommander _vehicle;

{
    deleteVehicle _x;
} forEach (_crew select {isNull objectParent _x});
