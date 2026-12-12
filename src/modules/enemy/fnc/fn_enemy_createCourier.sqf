/*
    File: fn_enemy_createCourier.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends a courier car with an officer from one enemy sector to another as a virtual group.

    Parameter(s):
        _origin - Sector the courier leaves from [STRING, defaults to ""]
        _destination - Sector the courier drives to [STRING, defaults to ""]

    Returns:
        Profile of the courier, locationNull when it could not be sent [LOCATION]
*/

#include "..\defines.hpp"

params [
    ["_origin", "", [""]],
    ["_destination", "", [""]]
];

if (_origin isEqualTo "" || {_destination isEqualTo ""}) exitWith {locationNull};

private _data = createHashMapFromArray [["destination", markerPos _destination]];

[COURIER_PROFILE_TYPE, KPLIB_side_enemy, markerPos _origin, [markerPos _destination], COURIER_SPEED, _data] call KPLIB_fnc_profile_create
