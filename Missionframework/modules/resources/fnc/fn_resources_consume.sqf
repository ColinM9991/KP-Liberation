/*
    File: fn_resources_consume.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Takes resources out of the storage areas of a FOB on the server. Crates are emptied in the
        order they are found and removed when empty.

    Parameter(s):
        _fob       - Position of the FOB [POSITION, defaults to []]
        _supplies  - Supplies to take [NUMBER, defaults to 0]
        _ammo      - Ammo to take [NUMBER, defaults to 0]
        _fuel      - Fuel to take [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_fob", [], [[]]],
    ["_supplies", 0, [0]],
    ["_ammo", 0, [0]],
    ["_fuel", 0, [0]]
];

private _crates = flatten ((nearestObjects [_fob, KPLIB_storageBuildings, KPLIB_range_fob]) apply {attachedObjects _x});

{
    private _class = CRATE_CLASSES select _forEachIndex;
    private _remaining = _x;

    {
        if (_remaining <= 0) exitWith {};

        private _value = _x getVariable ["KPLIB_crate_value", 0];

        if (_value > _remaining) then {
            _x setVariable ["KPLIB_crate_value", _value - _remaining, true];
            _remaining = 0;
        } else {
            detach _x;
            deleteVehicle _x;
            _remaining = _remaining - _value;
        };
    } forEach (_crates select {typeOf _x isEqualTo _class});

    [CRATE_SPEND_STATS select _forEachIndex, _x] call KPLIB_fnc_campaign_addStat;
} forEach [_supplies, _ammo, _fuel];

[] call KPLIB_fnc_resources_update;
