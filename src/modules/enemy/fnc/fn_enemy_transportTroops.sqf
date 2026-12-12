/*
    File: fn_enemy_transportTroops.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets a troop transport of a battlegroup carry a squad: the squad boards when the transport
        gets near the player objective it drives to, and dismounts there.

    Parameter(s):
        _vehicle - Troop transport [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_vehicle", objNull, [objNull]]
];

if (isNull _vehicle) exitWith {};

private _objective = [getPosATL _vehicle] call KPLIB_fnc_enemy_getNearestObjective;

if (_objective isEqualTo []) exitWith {};

[{
    params ["_vehicle", "_objective"];

    !alive _vehicle
    || {!alive (driver _vehicle)}
    || {_vehicle distance _objective < TRANSPORT_UNLOAD_DISTANCE && {!surfaceIsWater (getPosATL _vehicle)}}
}, KPLIB_fnc_enemy_unloadTroops, [_vehicle, _objective, getPosATL _vehicle]] call CBA_fnc_waitUntilAndExecute;
