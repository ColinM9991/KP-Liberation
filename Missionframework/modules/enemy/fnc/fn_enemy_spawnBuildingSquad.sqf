/*
    File: fn_enemy_spawnBuildingSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns one group of units on building positions of a sector and makes them hold there.

    Parameter(s):
        _type - "army" or "militia" [STRING, defaults to "army"]
        _amount - Number of units [NUMBER, defaults to 0]
        _positions - Free building positions, used positions are removed [ARRAY, defaults to []]
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Spawned units [ARRAY]
*/

params [
    ["_type", "army", [""]],
    ["_amount", 0, [0]],
    ["_positions", [], [[]]],
    ["_sector", "", [""]]
];

private _classes = [[] call KPLIB_fnc_enemy_getSquadComposition, KPLIB_o_militiaInfantry] select (_type == "militia");
private _group = createGroup [KPLIB_side_enemy, true];
private _units = [];

for "_member" from 1 to (_amount min (count _positions)) do {
    private _unit = [selectRandom _classes, markerPos _sector, _group] call KPLIB_fnc_core_createManagedUnit;

    _unit setDir (random 360);
    _unit setPos (_positions deleteAt (floor (random (count _positions))));
    [_unit, _sector] call KPLIB_fnc_enemy_addDefender;

    _units pushBack _unit;
};

_units
