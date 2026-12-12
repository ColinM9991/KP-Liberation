/*
    File: fn_civilian_protectBlastBuildings.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Notes the town buildings an IED blast is about to damage, so their loss does not count against the players.

    Parameter(s):
        _position - Position of the blast [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _town = [_position] call KPLIB_fnc_civilian_getTown;

if !(_town in GVAR(sectorBuildings)) exitWith {};

private _intact = (_position nearObjects ["House", IED_BLAST_BUILDING_RADIUS]) select {
    [alive _x, damage _x isEqualTo 0] select KPLIB_param_buildingDamaged
};

[{
    params ["_town", "_intact"];

    private _lost = {[!alive _x, damage _x > 0] select KPLIB_param_buildingDamaged} count _intact;

    if (_lost > 0 && {_town in GVAR(sectorBuildings)}) then {
        GVAR(sectorBuildings) set [_town, (GVAR(sectorBuildings) get _town) - _lost];
    };
}, [_town, _intact], IED_BLAST_SETTLE] call CBA_fnc_waitAndExecute;
