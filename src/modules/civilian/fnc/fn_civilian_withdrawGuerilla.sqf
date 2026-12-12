/*
    File: fn_civilian_withdrawGuerilla.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes the guerillas that survived a fight. Every survivor strengthens the resistance.

    Parameter(s):
        _groups - Guerilla groups [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_groups", [], [[]]]
];

private _survivors = [];

{
    _survivors append ((units _x) select {alive _x});
} forEach (_groups select {!isNull _x});

if (_survivors isEqualTo []) exitWith {};

{
    deleteVehicle _x;
} forEach _survivors;

["KPLIB_civilian_event_guerillaStrengthChangeRequested", [GUERILLA_SURVIVOR_STRENGTH * (count _survivors)]] call CBA_fnc_serverEvent;
