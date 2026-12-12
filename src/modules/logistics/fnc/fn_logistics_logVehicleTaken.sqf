/*
    File: fn_logistics_logVehicleTaken.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Writes a server log entry for a civilian vehicle that was seized or an enemy vehicle that was
        captured.

    Parameter(s):
        _vehicle - Vehicle that was taken [OBJECT, defaults to objNull]
        _player - Player who took it [OBJECT, defaults to objNull]
        _text - Log text with the placeholders player name, vehicle name and class [STRING, defaults to ""]

    Returns:
        Nothing
*/

params [
    ["_vehicle", objNull, [objNull]],
    ["_player", objNull, [objNull]],
    ["_text", "", [""]]
];

[
    format [_text, name _player, getText (configOf _vehicle >> "displayName"), typeOf _vehicle],
    "CAPTURED"
] call KPLIB_fnc_core_log;
