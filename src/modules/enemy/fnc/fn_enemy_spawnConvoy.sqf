/*
    File: fn_enemy_spawnConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawn code of the convoy profiles. Spawns the vehicles in a column, loads the supplies and sends the convoy on.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Groups of the convoy [ARRAY of GROUPs]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;
private _destination = _data getOrDefault ["destination", _position];
private _roads = _position nearRoads COURIER_ROAD_RANGE;

if (_roads isNotEqualTo []) then {
    _position = getPosATL (_roads select 0);
};

private _direction = _position getDir _destination;
private _convoy = createGroup [KPLIB_side_enemy, true];
private _vehicles = [];

{
    private _vehicle = [_position getPos [CONVOY_SPACING * _forEachIndex, _direction + 180], _x, false, false] call KPLIB_fnc_enemy_spawnVehicle;

    if (!isNull _vehicle) then {
        _vehicle setDir _direction;
        _vehicle setVariable ["KPLIB_enemy_convoy", _profile];
        [_vehicle] call KPLIB_fnc_enemy_watchConvoyVehicle;
        ["KPLIB_enemy_event_convoyWatchRequested", [_vehicle], entities "HeadlessClient_F"] call CBA_fnc_targetEvent;
        (units (_vehicle getVariable ["KPLIB_enemy_crewGroup", grpNull])) joinSilent _convoy;
        _vehicles pushBack _vehicle;
    };
} forEach (_data getOrDefault ["vehicles", []]);

if (_vehicles isEqualTo []) exitWith {[]};

{
    if (typeOf _x isEqualTo KPLIB_o_transportTruckAmmo) then {
        private _slots = (count (KPLIB_transportConfigMap getOrDefault [KPLIB_o_transportTruckAmmo, []])) - 2;

        for "_crate" from 1 to _slots do {
            [[KPLIB_b_crateAmmo, 100, _x getPos [8, random 360]] call KPLIB_fnc_resources_createCrate, CONVOY_CRATE_LOAD_RADIUS] call KPLIB_fnc_logistics_loadCrate;
        };
    };
} forEach _vehicles;

_data set ["objects", _vehicles];
_data set ["isAlerted", false];

_convoy setFormation "FILE";
_convoy setBehaviour "SAFE";
_convoy setCombatMode "GREEN";
_convoy setSpeedMode "LIMITED";
[_convoy] call KPLIB_fnc_core_resetWaypoints;
[_convoy, _destination, 0, ["MOVE"], ["UNCHANGED", "UNCHANGED", "NO CHANGE", 50]] call KPLIB_fnc_core_addWaypoints;

private _troopTruck = _vehicles param [(_vehicles findIf {typeOf _x isEqualTo KPLIB_o_transportTruck}), objNull];
private _troops = createGroup [KPLIB_side_enemy, true];

[_troops, (_data getOrDefault ["troops", []]) apply {[_x, _position, "PRIVATE", 5]}, {
    params ["_soldier", "_arguments"];

    _soldier moveInCargo (_arguments select 0);
}, {
    params ["_troops", "_arguments"];

    private _convoy = _arguments select 1;
    private _headlessClient = [count units _convoy + count units _troops] call KPLIB_fnc_core_getLessLoadedHC;

    if (!isNull _headlessClient) then {
        {
            _x setGroupOwner (owner _headlessClient);
        } forEach [_convoy, _troops];
    };
}, [_troopTruck, _convoy]] call KPLIB_fnc_core_spawnUnits;

[_convoy, _troops]
