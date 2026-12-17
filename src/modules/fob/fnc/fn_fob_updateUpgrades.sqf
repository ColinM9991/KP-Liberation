/*
    File: fn_fob_updateUpgrades.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates the upgrades available at each FOB.

    Parameter(s):
        _buildings - Buildings at each rescanned FOB [HASHMAP, defaults to createHashMap]

    Returns:
        Upgrade names by FOB position [HASHMAP]
*/

#include "..\defines.hpp"

params [
    ["_buildings", createHashMap, [createHashMap]]
];

if (!isServer) exitWith {createHashMap};

private _classes = UPGRADE_CLASSES;
private _previous = GVAR(upgradesByFob);
private _byFob = createHashMap;

private _upgrades = ([] call KPLIB_fnc_fob_getFobs) apply {
    private _fob = _x;
    private _names = _previous getOrDefault [_fob, []];

    if (_fob in _buildings) then {
        _names = [];

        {
            private _name = _classes getOrDefault [typeOf _x, ""];

            if (_name isNotEqualTo "" && {alive _x}) then {
                _names pushBackUnique _name;
            };
        } forEach (_buildings get _fob);
    };

    _byFob set [_fob, _names];
    _names
};

SVAR(upgradesByFob, _byFob);

if (_upgrades isNotEqualTo PGVAR(upgrades, [])) then {
    PSVAR(upgrades, _upgrades);
};

_byFob
