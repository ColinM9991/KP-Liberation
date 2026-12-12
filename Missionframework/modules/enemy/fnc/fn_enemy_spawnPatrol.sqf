/*
    File: fn_enemy_spawnPatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawn code of the patrol profiles. Spawns the infantry squad or the crewed vehicle of a patrol
        where the profile is, gives it its waypoints and hands it to a headless client.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Group of the patrol, grpNull when it could not be placed [GROUP]
*/

params [
    ["_profile", locationNull, [locationNull]]
];


private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;
private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _group = grpNull;

if ("vehicle" in _data) then {
    private _vehicle = [_position, _data get "vehicle"] call KPLIB_fnc_enemy_spawnVehicle;

    _vehicle setDamage (_data getOrDefault ["vehicleDamage", 0]);
    _group = group (effectiveCommander _vehicle);
} else {
    _group = createGroup [KPLIB_side_enemy, true];

    {
        [_x, _position, _group, "PRIVATE", 0.5] call KPLIB_fnc_core_createManagedUnit;
    } forEach (_data getOrDefault ["units", []]);
};

if (isNull _group) exitWith {grpNull};

[_group] call KPLIB_fnc_enemy_routePatrol;

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

if (!isNull _headlessClient) then {
    _group setGroupOwner (owner _headlessClient);
};

_group
