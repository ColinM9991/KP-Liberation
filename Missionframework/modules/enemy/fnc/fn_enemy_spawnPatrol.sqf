/*
    File: fn_enemy_spawnPatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawn code of the patrol profiles. Spawns the squad or vehicle of a patrol and gives it its waypoints.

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
private _route = {
    params ["_group"];

    if (isNull _group) exitWith {};

    [_group] call KPLIB_fnc_enemy_routePatrol;

    private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

    if (!isNull _headlessClient) then {
        _group setGroupOwner (owner _headlessClient);
    };
};

if ("vehicle" in _data) then {
    private _vehicle = [_position, _data get "vehicle", false, true, _route] call KPLIB_fnc_enemy_spawnVehicle;

    _vehicle setDamage (_data getOrDefault ["vehicleDamage", 0]);
    _group = _vehicle getVariable ["KPLIB_enemy_crewGroup", grpNull];
} else {
    _group = createGroup [KPLIB_side_enemy, true];

    [_group, (_data getOrDefault ["units", []]) apply {[_x, _position, "PRIVATE", 0.5]}, {}, _route] call KPLIB_fnc_core_spawnUnits;
};

_group
