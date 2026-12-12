/*
    File: fn_enemy_spawnCourier.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawn code of the courier profiles. Spawns the car, its crew and the officer and sends them on.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Group of the courier, grpNull when the car could not be placed [GROUP]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;
private _roads = _position nearRoads COURIER_ROAD_RANGE;

if (_roads isNotEqualTo []) then {
    _position = getPosATL (_roads select 0);
};

private _vehicle = [_position, KPLIB_o_mrap] call KPLIB_fnc_enemy_spawnVehicle;

if (isNull _vehicle) exitWith {grpNull};

private _group = _vehicle getVariable ["KPLIB_enemy_crewGroup", grpNull];
private _officer = [KPLIB_o_officer, _position, _group, "CAPTAIN"] call KPLIB_fnc_core_createManagedUnit;

_officer moveInCargo _vehicle;
_data set ["officer", _officer];
_data set ["vehicle", _vehicle];

[_group] call KPLIB_fnc_core_resetWaypoints;
[_group, _data getOrDefault ["destination", _position], 0, ["MOVE"], ["NORMAL", "SAFE", "YELLOW", 50]] call KPLIB_fnc_core_addWaypoints;

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

if (!isNull _headlessClient) then {
    _group setGroupOwner (owner _headlessClient);
};

_group
