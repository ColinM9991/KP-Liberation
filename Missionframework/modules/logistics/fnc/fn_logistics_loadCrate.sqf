/*
    File: fn_logistics_loadCrate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Loads a crate on the nearest transport vehicle that stands still and has a free cargo position.

    Parameter(s):
        _crate - Crate to load [OBJECT, defaults to objNull]
        _radius - Search radius for transport vehicles [NUMBER, defaults to CRATE_LOAD_RADIUS]

    Returns:
        Crate was loaded [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_crate", objNull, [objNull]],
    ["_radius", CRATE_LOAD_RADIUS, [0]]
];

if (isNull _crate) exitWith {false};

private _trucks = (_crate nearEntities [KPLIB_transport_classes, _radius]) select {
    alive _x && {speed _x < TRUCK_MAX_LOAD_SPEED} && {(getPos _x select 2) < TRUCK_MAX_LOAD_HEIGHT}
};
private _loaded = false;

{
    private _truck = _x;
    private _config = [KPLIB_transportConfigs, KPLIB_transportConfigs findIf {(_x select 0) == typeOf _truck}, []] call KPLIB_fnc_core_selectOrDefault;
    private _load = _truck getVariable ["KPLIB_ammo_truck_load", 0];

    if (_load < (count _config - TRUCK_CONFIG_FIRST_SLOT)) exitWith {
        _crate attachTo [_truck, _config select (TRUCK_CONFIG_FIRST_SLOT + _load)];
        [_crate, false] remoteExec ["enableRopeAttach"];
        _truck setVariable ["KPLIB_ammo_truck_load", _load + 1, true];
        _loaded = true;
    };
} forEach _trucks;

_loaded
