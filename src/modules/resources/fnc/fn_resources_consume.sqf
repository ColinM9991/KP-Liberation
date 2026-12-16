/*
    File: fn_resources_consume.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks the entire build cost against live FOB storage and takes payment in the same
        unscheduled server call. A shortfall leaves every crate untouched.

    Parameter(s):
        _fob - FOB position [ARRAY, defaults to []]
        _cost - Supplies, ammo and fuel to spend [ARRAY, defaults to [0, 0, 0]]

    Returns:
        True if the full cost was paid [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_fob", [], [[]]],
    ["_cost", [0, 0, 0], [[]], 3]
];

if (!isServer || {_fob isEqualTo []} || {(_cost findIf {_x < 0}) isNotEqualTo -1}) exitWith {false};
if (_cost isEqualTo [0, 0, 0]) exitWith {true};

private _storages = [_fob] call KPLIB_fnc_resources_getFobStorages;
private _remaining = [_storages, _cost, true] call KPLIB_fnc_resources_takeResources;

if (_remaining isNotEqualTo [0, 0, 0]) exitWith {false};

{
    [CRATE_SPEND_STATS select _forEachIndex, _x] call KPLIB_fnc_campaign_addStat;
} forEach _cost;

true
