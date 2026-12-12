/*
    File: fn_enemy_getProfileStrength.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts how strong the group of an enemy profile is in a fight between virtual groups.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Strength, one for each soldier and more for a vehicle [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _infantry = count (_data getOrDefault ["units", []]);
private _vehicles = count (_data getOrDefault ["vehicles", []]) + ([0, 1] select ("vehicle" in _data));

{
    _infantry = _infantry + count _x;
} forEach (_data getOrDefault ["squads", []]);

_infantry + VEHICLE_STRENGTH * _vehicles
