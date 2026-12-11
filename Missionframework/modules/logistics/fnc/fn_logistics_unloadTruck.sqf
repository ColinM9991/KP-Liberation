/*
    File: fn_logistics_unloadTruck.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Unloads all crates of a transport vehicle and places them in a row behind it, one after the
        other. The vehicle and the crates take no damage while they are moved.

    Parameter(s):
        _truck - Transport vehicle to unload [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_truck", objNull, [objNull]]
];

if ((_truck getVariable ["KPLIB_ammo_truck_load", 0]) <= 0) exitWith {};

private _config = [KPLIB_transportConfigs, KPLIB_transportConfigs findIf {(_x select 0) == typeOf _truck}, []] call KPLIB_fnc_core_selectOrDefault;
private _offset = [_config, TRUCK_CONFIG_UNLOAD_OFFSET, 0] call KPLIB_fnc_core_selectOrDefault;
private _crates = attachedObjects _truck;

_truck setVariable ["KPLIB_ammo_truck_load", 0, true];
[_truck, false] remoteExec ["KPLIB_fnc_core_protectObject"];

{
    [
        KPLIB_fnc_logistics_unloadCrate,
        [_x, _truck, _offset - _forEachIndex * CRATE_UNLOAD_SPACING],
        _forEachIndex * CRATE_UNLOAD_INTERVAL
    ] call CBA_fnc_waitAndExecute;
} forEach _crates;

[{
    params ["_truck"];

    [_truck] remoteExec ["KPLIB_fnc_core_protectObject"];
    [localize "STR_BOX_UNLOADED"] call KPLIB_fnc_core_showHint;
}, [_truck], (count _crates) * CRATE_UNLOAD_INTERVAL + CRATE_UNLOAD_SETTLE_DELAY] call CBA_fnc_waitAndExecute;
