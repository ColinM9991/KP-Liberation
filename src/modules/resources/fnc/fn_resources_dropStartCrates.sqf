/*
    File: fn_resources_dropStartCrates.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Drops two crates of each resource from the air around a position and marks them with green
        smoke shortly before they land.

    Parameter(s):
        _position - Position to drop the crates at [POSITION, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _dropPosition = [_position select 0, _position select 1, START_CRATE_HEIGHT];
private _crates = [];

for "_i" from 1 to START_CRATE_COUNT do {
    private _crate = createVehicle [KPLIB_crates select (_i % 3), _dropPosition, [], START_CRATE_SPREAD, "FLY"];
    [_crate, true] call KPLIB_fnc_core_clearCargo;
    _crate setVariable ["KPLIB_crate_value", START_CRATE_VALUE, true];
    _crate setMass CRATE_MASS;
    [objNull, _crate] call BIS_fnc_curatorObjectEdited;

    ["KPLIB_resources_event_crateLooseChanged", [_crate, true]] call CBA_fnc_globalEvent;

    _crates pushBack _crate;
};

PSVAR(startCrates, _crates);

[{
    {
        private _smoke = createVehicle [START_CRATE_SMOKE, getPosATL _x, [], 0, "CAN_COLLIDE"];
        _smoke attachTo [_x];
    } forEach _this;
}, _crates, START_CRATE_SMOKE_DELAY] call CBA_fnc_waitAndExecute;
