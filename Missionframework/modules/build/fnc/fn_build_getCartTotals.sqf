/*
    File: fn_build_getCartTotals.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        Totals the cost, units and aircraft of every item in the build cart.
    
    Parameter(s):
        None
    
    Returns:
        [supplies, ammo, fuel, units, units joining the player's group, helicopters, planes] [ARRAY]
*/

#include "..\defines.hpp"

private _supplies = 0;
private _ammo = 0;
private _fuel = 0;
private _units = 0;
private _groupUnits = 0;
private _helis = 0;
private _planes = 0;

{
    (_x getVariable ["KPLIB_buildPrice", [0, 0, 0]]) params ["_supplyCost", "_ammoCost", "_fuelCost"];
    private _className = _x getVariable ["KPLIB_build_className", typeOf _x];

    _supplies = _supplies + _supplyCost;
    _ammo = _ammo + _ammoCost;
    _fuel = _fuel + _fuelCost;

    switch (true) do {
        case (_className isEqualType []): {
            _units = _units + count _className;
        };
        case (_className isKindOf "Man"): {
            _units = _units + 1;
            _groupUnits = _groupUnits + 1;
        };
        case ((toLower _className) in KPLIB_b_air_classes && {!([_className] call KPLIB_fnc_core_isClassUAV)}): {
            if (_className isKindOf "Plane") then {_planes = _planes + 1};
            if (_className isKindOf "Helicopter") then {_helis = _helis + 1};
        };
    };
} forEach GVAR(buildCart);

[_supplies, _ammo, _fuel, _units, _groupUnits, _helis, _planes]
