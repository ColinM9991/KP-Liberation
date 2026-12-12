/*
    File: fn_resources_createCrate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns a resource crate.

    Parameter(s):
        _class     - Classname of the crate [STRING, defaults to KPLIB_b_crateSupply]
        _amount    - Amount of the resource in the crate [NUMBER, defaults to 100]
        _position  - Position of the crate [POSITION, defaults to [0, 0, 0]]

    Returns:
        Created crate, objNull when the classname is no resource crate [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_class", KPLIB_b_crateSupply, [""]],
    ["_amount", CRATE_CAPACITY, [0]],
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

if !(_class in KPLIB_crates) exitWith {objNull};

private _crate = createVehicle [_class, _position, [], 0, "NONE"];
_crate setMass CRATE_MASS;
_crate setVariable ["KPLIB_crate_value", _amount, true];
[_crate, true] call KPLIB_fnc_core_clearCargo;
[_crate] call KPLIB_fnc_core_addObjectInit;

["KPLIB_resources_event_crateLooseChanged", [_crate, true]] call CBA_fnc_globalEvent;

_crate
