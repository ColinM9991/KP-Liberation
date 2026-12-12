/*
    File: fn_civilian_spawnCell.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawn code of the guerilla cell profiles. Spawns the fighters of a cell and lets them patrol their town.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Group of the cell [GROUP]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;
private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _group = [_position, _data getOrDefault ["count", 0]] call KPLIB_fnc_civilian_spawnGuerillaGroup;

[_group, _position, CELL_PATROL_RADIUS, ["MOVE", "MOVE", "MOVE", "CYCLE"], ["LIMITED", "SAFE", "YELLOW"]] call KPLIB_fnc_core_addWaypoints;

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

if (!isNull _headlessClient) then {
    _group setGroupOwner (owner _headlessClient);
};

_group
