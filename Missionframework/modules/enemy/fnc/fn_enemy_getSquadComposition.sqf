/*
    File: fn_enemy_getSquadComposition.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Picks the classes of an infantry squad. An army squad may come as an anti tank, anti air or
        anti infantry squad, more likely the more the enemy has suffered from that threat.

    Parameter(s):
        _type - "army" or "militia" [STRING, defaults to "army"]

    Returns:
        Unit classes [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_type", "army", [""]]
];

if (_type != "army") exitWith {
    private _squad = [];

    for "_member" from 1 to ceil (MILITIA_SQUAD_SIZE * (KPLIB_param_unitcap min 1)) do {
        _squad pushBack (selectRandom KPLIB_o_militiaInfantry);
    };

    _squad
};

([] call KPLIB_fnc_enemy_getWeights) params ["_infantry", "_armor", "_air"];

private _specialists = [[_armor, KPLIB_o_squadTank], [_air, KPLIB_o_squadAir], [_infantry, KPLIB_o_squadInf]];
private _index = _specialists findIf {
    _x params ["_weight"];

    _weight > WEIGHT_SQUAD_THRESHOLD && {(random 100) < (_weight - WEIGHT_SQUAD_BASE) * WEIGHT_SQUAD_FACTOR}
};

if (_index < 0) exitWith {KPLIB_o_squadStd};

(_specialists select _index) select 1
