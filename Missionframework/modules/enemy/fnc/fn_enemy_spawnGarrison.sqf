/*
    File: fn_enemy_spawnGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the garrison of an activated sector on this machine: vehicles, units inside buildings, the military post squad,
        the regular squads, civilians, IEDs and guerillas. Tells the server once the garrison stands.
        Has to run in the scheduled environment.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]]
];

private _position = markerPos _marker;
private _units = [];

GVAR(garrisons) set [_marker, _units];

([_marker] call KPLIB_fnc_enemy_getGarrisonComposition) params [
    "_squadType", "_squadCount", "_vehicles", "_buildingUnits", "_buildingRange", "_iedCount", "_guerilla"
];

if (KPLIB_sectorspawn_debug) then {
    [
        format [
            "Sector %1 (%2) garrison on %3 - Squad type: %4 - Squads: %5 - Vehicles: %6 - Building units: %7",
            markerText _marker, _marker, debug_source, _squadType, _squadCount, count _vehicles, _buildingUnits
        ],
        "SECTORSPAWN"
    ] remoteExecCall ["KPLIB_fnc_core_log", 2];
};

{
    private _vehicle = [_position, _x] call KPLIB_fnc_spawnVehicle;
    [group ((crew _vehicle) select 0), _position] spawn add_defense_waypoints;

    _units pushBack _vehicle;
    _units append (crew _vehicle);

    sleep GARRISON_VEHICLE_SPAWN_DELAY;
} forEach _vehicles;

if (_buildingUnits > 0) then {
    private _buildingPositions = [];

    {
        _buildingPositions append (_x buildingPos -1);
    } forEach ((nearestObjects [_position, ["House"], _buildingRange]) select {alive _x});

    if (count _buildingPositions > GARRISON_MIN_BUILDING_POSITIONS) then {
        _units append ([_squadType, _buildingUnits, _buildingPositions, _marker] call KPLIB_fnc_spawnBuildingSquad);
    };
};

_units append ([_position] call KPLIB_fnc_spawnMilitaryPostSquad);

for "_i" from 1 to _squadCount do {
    private _group = [_marker, [_squadType] call KPLIB_fnc_getSquadComp] call KPLIB_fnc_spawnRegularSquad;
    [_group, _position] spawn add_defense_waypoints;

    _units append (units _group);
};

if (KPLIB_use_liberation_civilians && {KPLIB_param_civActivity > 0}) then {
    _units append ([_marker] call KPLIB_fnc_spawnCivilians);
};

[_marker, _buildingRange, _iedCount] spawn ied_manager;

if (_guerilla) then {
    [_marker] spawn sector_guerilla;
};

sleep GARRISON_SETTLE_DELAY;

if !(_marker in KPLIB_sectors_tower) then {
    [_marker] remoteExec ["reinforcements_remote_call", 2];
};

["KPLIB_campaign_event_garrisonSpawned", [_marker]] call CBA_fnc_serverEvent;
