/*
    File: fn_campaign_spawnPlayerGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the units the players left to hold an attacked sector.

    Parameter(s):
        _sector - Sector namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", locationNull, [locationNull]]
];

private _marker = SECTOR_MARKER(_sector);

([_marker] call KPLIB_fnc_campaign_getPlayerGarrison) params ["_infantry", "_vehicles"];

if (_infantry isEqualTo [] && {_vehicles isEqualTo []}) exitWith {};

[_marker, [], []] call KPLIB_fnc_campaign_setPlayerGarrison;

private _position = markerPos _marker;
private _groups = [];
private _spawnedVehicles = [];

{
    private _vehiclePosition = _position findEmptyPosition PLAYER_GARRISON_VEHICLE_SEARCH;

    if (_vehiclePosition isEqualTo []) then {
        _vehiclePosition = _position getPos [random PLAYER_GARRISON_SPREAD, random 360];
    };

    private _vehicle = createVehicle [_x, _vehiclePosition, [], 0, "NONE"];
    [_vehicle] call KPLIB_fnc_core_addObjectInit;
    _spawnedVehicles pushBack _vehicle;
} forEach _vehicles;

for "_first" from 0 to (count _infantry - 1) step PLAYER_GARRISON_GROUP_SIZE do {
    private _group = createGroup [KPLIB_side_player, true];
    private _groupPosition = _position getPos [random PLAYER_GARRISON_SPREAD, random 360];

    _groups pushBack _group;

    [_group, (_infantry select [_first, PLAYER_GARRISON_GROUP_SIZE]) apply {[_x, _groupPosition]}, {}, {
        params ["_group", "_position"];

        _group setBehaviour "COMBAT";
        [_group, _position, PLAYER_GARRISON_SPREAD, ["SAD"]] call KPLIB_fnc_core_addWaypoints;
        [_group] call KPLIB_fnc_core_offloadGroup;
    }, _position] call KPLIB_fnc_core_spawnUnits;
};

_sector setVariable ["KPLIB_campaign_playerGarrison", [_groups, _spawnedVehicles]];
