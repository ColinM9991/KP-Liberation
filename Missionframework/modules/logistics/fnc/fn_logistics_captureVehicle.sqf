/*
    File: fn_logistics_captureVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks an enemy vehicle as captured the first time a player enters it and tells the server.

    Parameter(s):
        _vehicle - Vehicle that was entered [OBJECT, defaults to objNull]
        _player - Player who entered [OBJECT, defaults to objNull]

    Returns:
        Vehicle was captured by this call [BOOL]
*/

params [
    ["_vehicle", objNull, [objNull]],
    ["_player", objNull, [objNull]]
];

if !((toLower typeOf _vehicle) in KPLIB_o_allVeh_classes) exitWith {false};
if (_vehicle getVariable ["KPLIB_captured", false]) exitWith {false};

_vehicle setVariable ["KPLIB_captured", true, true];

["KPLIB_logistics_event_vehicleCaptured", [_vehicle, _player]] call CBA_fnc_serverEvent;

true
