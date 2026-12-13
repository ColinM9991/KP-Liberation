/*
    File: fn_core_createManagedUnit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates a unit in the given group and runs its object init.

    Parameter(s):
        _type - Unit class name [STRING, defaults to ""]
        _spawnPos - Spawn position, object or group [ARRAY or OBJECT or GROUP, defaults to [0, 0, 0]]
        _group - Group the unit joins [GROUP, defaults to grpNull]
        _rank - Rank of the unit [STRING, defaults to "PRIVATE"]
        _placement - Placement radius [NUMBER, defaults to 0]

    Returns:
        Created unit [OBJECT]
*/

params [
    ["_type", "", [""]],
    ["_spawnPos", [0, 0, 0], [[], objNull, grpNull], [2, 3]],
    ["_group", grpNull, [grpNull]],
    ["_rank", "PRIVATE", [""]],
    ["_placement", 0, [0]]
];

private _unit = objNull;

isNil {
    private _groupTemp = createGroup [civilian, true];

    _unit = _groupTemp createUnit [_type, _spawnPos, [], _placement, "FORM"];
    _unit setRank _rank;

    [_unit] joinSilent _group;
    deleteGroup _groupTemp;

    [_unit] call KPLIB_fnc_core_initUnitBehaviour;
};

_unit
