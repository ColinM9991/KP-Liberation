/*
    File: fn_enemy_dropParatroopers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets the paratroopers jump one after the other, then sends them and their helicopter to search
        and destroy around the drop position.

    Parameter(s):
        _helicopter - Helicopter that carries them [OBJECT, defaults to objNull]
        _position - Drop position [ARRAY, defaults to [0, 0, 0]]
        _pilots - Group of the helicopter crew [GROUP, defaults to grpNull]
        _paratroopers - Group of the paratroopers [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_helicopter", objNull, [objNull]],
    ["_position", [0, 0, 0], [[]]],
    ["_pilots", grpNull, [grpNull]],
    ["_paratroopers", grpNull, [grpNull]]
];

private _jumpers = units _paratroopers;

{
    [{
        unassignVehicle _this;
        moveOut _this;
    }, _x, _forEachIndex * PARATROOPER_JUMP_INTERVAL] call CBA_fnc_waitAndExecute;
} forEach _jumpers;

[{
    params ["_helicopter", "_position", "_pilots", "_paratroopers"];

    [_pilots] call KPLIB_fnc_core_resetWaypoints;
    [_paratroopers] call KPLIB_fnc_core_resetWaypoints;

    _helicopter flyInHeight PARATROOPER_FLIGHT_HEIGHT;

    [_pilots, _position, 200, ["SAD", "SAD", "SAD"], ["UNCHANGED", "COMBAT", "RED"]] call KPLIB_fnc_core_addWaypoints;
    [_pilots, _position, 200, ["SAD", "SAD"]] call KPLIB_fnc_core_addWaypoints;
    _pilots setCurrentWaypoint [_pilots, 1];

    [_paratroopers, _position, 100, ["SAD", "SAD", "SAD", "SAD", "SAD"]] call KPLIB_fnc_core_addWaypoints;

    [_pilots] call KPLIB_fnc_core_offloadGroup;
    [_paratroopers] call KPLIB_fnc_core_offloadGroup;
}, _this, (count _jumpers) * PARATROOPER_JUMP_INTERVAL + 1] call CBA_fnc_waitAndExecute;
