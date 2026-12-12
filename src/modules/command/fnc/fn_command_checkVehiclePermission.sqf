/*
    File: fn_command_checkVehiclePermission.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Moves the player out of a vehicle the player has no permission for. Cargo seats and parachutes are always allowed.

    Parameter(s):
        _vehicle - Vehicle the player entered or switched seats in [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_vehicle", objNull, [objNull]]
];

if ((_vehicle getCargoIndex player) isNotEqualTo -1 || {_vehicle isKindOf "ParachuteBase"}) exitWith {};

private _vehiclePermissions = VEHICLE_PERMISSIONS;
private _index = _vehiclePermissions findIf {_vehicle isKindOf (_x select 0)};

if (_index isEqualTo -1) exitWith {};

(_vehiclePermissions select _index) params ["", "_permission", "_message"];

if ([_permission] call KPLIB_fnc_command_hasPermission) exitWith {};

moveOut player;
hint localize _message;
