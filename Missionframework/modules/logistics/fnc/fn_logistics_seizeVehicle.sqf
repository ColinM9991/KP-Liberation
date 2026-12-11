/*
    File: fn_logistics_seizeVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks a civilian vehicle as seized the first time a player enters it and tells the server.

    Parameter(s):
        _vehicle - Vehicle that was entered [OBJECT, defaults to objNull]
        _player - Player who entered [OBJECT, defaults to objNull]

    Returns:
        Vehicle was seized by this call [BOOL]
*/

params [
    ["_vehicle", objNull, [objNull]],
    ["_player", objNull, [objNull]]
];

if !((typeOf _vehicle) in KPLIB_c_vehicles) exitWith {false};
if (_vehicle getVariable ["KPLIB_seized", false]) exitWith {false};

_vehicle setVariable ["KPLIB_seized", true, true];

["KPLIB_logistics_event_vehicleSeized", [_vehicle, _player]] call CBA_fnc_serverEvent;

true
