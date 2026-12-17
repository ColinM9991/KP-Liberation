/*
    File: fn_core_createManagedUnit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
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
        Created unit or objNull on failure [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_type", "", [""]],
    ["_spawnPos", [0, 0, 0], [[], objNull, grpNull], [2, 3]],
    ["_group", grpNull, [grpNull]],
    ["_rank", "PRIVATE", [""]],
    ["_placement", 0, [0]]
];

if (isNull _group || {_type isEqualTo ""}) exitWith {objNull};

private _unit = objNull;

isNil {
    private _classSide = getNumber (configFile >> "CfgVehicles" >> _type >> "side");
    private _direct = local _group && {_classSide isEqualTo (CORE_CONFIG_SIDES find (side _group))};
    private _spawnGroup = if (_direct) then [{_group}, {createGroup [civilian, true]}];

    if (isNull _spawnGroup) exitWith {};

    _unit = _spawnGroup createUnit [_type, _spawnPos, [], _placement, "FORM"];

    if (isNull _unit) exitWith {
        if (!_direct) then {
            deleteGroup _spawnGroup;
        };
    };

    _unit setRank _rank;

    if (!_direct) then {
        [_unit] joinSilent _group;
        deleteGroup _spawnGroup;
    };

    [_unit] call KPLIB_fnc_core_initUnitBehaviour;
};

_unit
