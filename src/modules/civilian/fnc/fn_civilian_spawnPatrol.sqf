/*
    File: fn_civilian_spawnPatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawn code of the civilian traffic profiles. Spawns the walkers or the car and sends them on.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Group of the traffic [GROUP]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;
private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _route = [_profile, "route", []] call KPLIB_fnc_profile_get;
private _routeIndex = [_profile, "routeIndex", 0] call KPLIB_fnc_profile_get;
private _group = createGroup [KPLIB_side_civilian, true];

[_group, (_data getOrDefault ["units", []]) apply {[_x, _position, "PRIVATE", 0.5]}, {
    params ["_unit"];

    _unit addEventHandler ["HandleDamage", KPLIB_fnc_civilian_handlePatrolDamage];
}, {
    params ["_group", "_arguments"];
    _arguments params ["_position", "_data", "_route", "_routeIndex"];

    if ("vehicle" in _data) then {
        private _road = [_position, PATROL_ROAD_RADIUS, []] call BIS_fnc_nearestRoad;
        private _vehiclePosition = [getPosATL _road, _position] select (isNull _road);
        private _vehicle = createVehicle [_data get "vehicle", _vehiclePosition, [], 0, "NONE"];
        private _driver = leader _group;

        _vehicle setDamage (_data getOrDefault ["vehicleDamage", 0]);
        _group addVehicle _vehicle;
        _driver moveInDriver _vehicle;
        _driver disableAI "FSM";
        _driver disableAI "AUTOCOMBAT";

        _vehicle addEventHandler ["HandleDamage", KPLIB_fnc_civilian_handlePatrolDamage];
    };

    [_group] call KPLIB_fnc_core_resetWaypoints;

    {
        [_group, _x, 0, ["MOVE"], ["LIMITED", "SAFE", "BLUE", 100]] call KPLIB_fnc_core_addWaypoints;
    } forEach ((_route select [_routeIndex]) + (_route select [0, _routeIndex]));

    [_group, _position, 100, ["CYCLE"]] call KPLIB_fnc_core_addWaypoints;

    private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

    if (!isNull _headlessClient) then {
        _group setGroupOwner (owner _headlessClient);
    };
}, [_position, _data, _route, _routeIndex]] call KPLIB_fnc_core_spawnUnits;

_group
