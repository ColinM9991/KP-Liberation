/*
    File: fn_enemy_watchConvoyVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells the server when players first hit a convoy vehicle that is local to this machine.

    Parameter(s):
        _vehicle - Convoy vehicle [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_vehicle", objNull, [objNull]]
];

if (isNull _vehicle) exitWith {};

_vehicle addEventHandler ["Hit", {
    params ["_vehicle", "_source"];

    if (
        _vehicle getVariable ["KPLIB_enemy_convoyHitSent", false]
        || {(side group _source) isNotEqualTo KPLIB_side_player}
    ) exitWith {};

    _vehicle setVariable ["KPLIB_enemy_convoyHitSent", true];
    ["KPLIB_enemy_event_convoyHit", [_vehicle]] call CBA_fnc_serverEvent;
}];
