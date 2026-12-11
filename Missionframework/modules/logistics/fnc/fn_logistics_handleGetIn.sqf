/*
    File: fn_logistics_handleGetIn.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Handles the local player entering a vehicle. Starts fuel consumption for the vehicle, marks a
        civilian vehicle as seized and an enemy vehicle as captured, and keeps a player who carries a
        crate out of the vehicle.

    Parameter(s):
        _player - Player who entered [OBJECT, defaults to objNull]
        _vehicle - Vehicle that was entered [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]],
    ["_vehicle", objNull, [objNull]]
];

if (!isNull (_player getVariable ["KPLIB_carriedObject", objNull])) exitWith {
    moveOut _player;
};

GVAR(fuelVehicles) pushBackUnique _vehicle;

[_vehicle, _player] call KPLIB_fnc_logistics_seizeVehicle;
[_vehicle, _player] call KPLIB_fnc_logistics_captureVehicle;
