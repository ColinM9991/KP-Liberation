/*
    File: fn_enemy_cleanVehicle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Deletes an enemy vehicle unless the players captured it.

    Parameter(s):
        _vehicle - Vehicle to delete [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_vehicle", objNull, [objNull]]
];

if (isNull _vehicle || {_vehicle getVariable ["KPLIB_captured", false]}) exitWith {};

deleteVehicle _vehicle;
