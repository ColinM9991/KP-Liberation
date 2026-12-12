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
        _onCrewed - Code run with [group, vehicle, arguments] once the crew is in. When given, the crew
                    spawns one unit at a time [CODE, defaults to {}]
        _arguments - Arguments handed to the code [ANY, defaults to []]

    Returns:
        Crew group [GROUP]
*/

params [
    ["_vehicle", objNull, [objNull]],
    ["_onCrewed", {}, [{}]],
    ["_arguments", []]
];

if (isNull _vehicle) exitWith {grpNull};

private _group = createGroup [KPLIB_side_enemy, true];
private _classes = [];

for "_member" from 1 to 3 do {
    _classes pushBack (selectRandom KPLIB_o_militiaInfantry);
};

if (_onCrewed isNotEqualTo {}) exitWith {
    [_vehicle, _group, _classes, _onCrewed, _arguments] call KPLIB_fnc_core_spawnCrew;

    _group
};

private _position = getPosATL _vehicle;
private _crew = _classes apply {[_x, _position, _group] call KPLIB_fnc_core_createManagedUnit};

(_crew select 0) moveInDriver _vehicle;
(_crew select 1) moveInGunner _vehicle;
(_crew select 2) moveInCommander _vehicle;

{
    deleteVehicle _x;
} forEach (_crew select {isNull objectParent _x});

_group
