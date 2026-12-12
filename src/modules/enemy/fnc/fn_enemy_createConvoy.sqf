/*
    File: fn_enemy_createConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a supply convoy from one enemy sector to another as a virtual group.

    Parameter(s):
        _origin - Sector the convoy leaves from [STRING, defaults to ""]
        _destination - Sector the convoy drives to [STRING, defaults to ""]

    Returns:
        Profile of the convoy, locationNull when it could not be sent [LOCATION]
*/

#include "..\defines.hpp"

params [
    ["_origin", "", [""]],
    ["_destination", "", [""]]
];

if (_origin isEqualTo "" || {_destination isEqualTo ""}) exitWith {locationNull};

private _data = createHashMapFromArray [
    ["destination", markerPos _destination],
    ["vehicles", [KPLIB_o_mrap, selectRandom KPLIB_o_armyVehiclesLight, KPLIB_o_transportTruckAmmo, KPLIB_o_transportTruck]],
    ["troops", [] call KPLIB_fnc_enemy_getSquadComposition]
];

[CONVOY_PROFILE_TYPE, KPLIB_side_enemy, markerPos _origin, [markerPos _destination], CONVOY_SPEED, _data] call KPLIB_fnc_profile_create
