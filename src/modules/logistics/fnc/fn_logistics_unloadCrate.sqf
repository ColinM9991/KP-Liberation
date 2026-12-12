/*
    File: fn_logistics_unloadCrate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Takes one crate off a transport vehicle and places it behind the vehicle. The crate takes no
        damage until it has settled.

    Parameter(s):
        _crate - Crate to unload [OBJECT, defaults to objNull]
        _truck - Transport vehicle the crate is loaded on [OBJECT, defaults to objNull]
        _distance - Distance in front of the vehicle to place the crate at, negative is behind [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_crate", objNull, [objNull]],
    ["_truck", objNull, [objNull]],
    ["_distance", 0, [0]]
];

if (isNull _crate || {isNull _truck}) exitWith {};

["KPLIB_core_event_protectionChanged", [_crate, false]] call CBA_fnc_globalEvent;

[{
    params ["_crate", "_truck", "_distance"];

    detach _crate;
    _crate setPos (_truck getPos [_distance, getDir _truck]);
    _crate setDir getDir _truck;
    _crate setVelocity [0, 0, 0];
    _crate setDamage 0;
}, _this, CRATE_UNLOAD_SETTLE_DELAY] call CBA_fnc_waitAndExecute;

[{
    params ["_crate"];

    ["KPLIB_core_event_protectionChanged", [_crate, true]] call CBA_fnc_globalEvent;
    ["KPLIB_core_event_ropeAttachChanged", [_crate, true]] call CBA_fnc_globalEvent;
}, _this, 2 * CRATE_UNLOAD_SETTLE_DELAY] call CBA_fnc_waitAndExecute;
