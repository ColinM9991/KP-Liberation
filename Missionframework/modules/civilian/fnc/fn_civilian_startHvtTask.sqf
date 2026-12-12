/*
    File: fn_civilian_startHvtTask.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reveals an enemy officer the informant knew about: he waits with a few guards next to a
        broken down vehicle far from the players. Killing him before he moves on costs the enemy
        readiness.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _spawn = [HVT_SPAWN_MIN_DISTANCE, HVT_SPAWN_MAX_DISTANCE, false] call KPLIB_fnc_enemy_getSpawnPoint;

if (_spawn isEqualTo "") exitWith {};

private _road = [markerPos _spawn, HVT_ROAD_RADIUS, []] call BIS_fnc_nearestRoad;

if (isNull _road) exitWith {};

private _position = getPos _road;
private _vehicle = createVehicle [KPLIB_o_mrap, _position, [], 0, "NONE"];
_vehicle setDir (getDir _road);

{
    _vehicle setHitPointDamage [_x, 1];
} forEach (((getAllHitPointsDamage _vehicle) select 0) select {"FWheel" in _x});

private _group = createGroup [KPLIB_side_enemy, true];
private _officer = [KPLIB_o_officer, _position, _group, "CAPTAIN", 30] call KPLIB_fnc_core_createManagedUnit;

for "_guard" from 1 to HVT_GUARDS do {
    [selectRandom KPLIB_o_militiaInfantry, _group, _group] call KPLIB_fnc_core_createManagedUnit;
};

[_group, _position, 100, ["MOVE"], ["LIMITED", "SAFE", "YELLOW", 10]] call KPLIB_fnc_core_addWaypoints;
[_group, _position, 100, ["MOVE", "MOVE", "MOVE", "CYCLE"]] call KPLIB_fnc_core_addWaypoints;

private _markerPosition = _position vectorAdd [INFORMANT_MARKER_OFFSET - random (2 * INFORMANT_MARKER_OFFSET), INFORMANT_MARKER_OFFSET - random (2 * INFORMANT_MARKER_OFFSET), 0];
private _marker = createMarker [HVT_MARKER, _markerPosition];
_marker setMarkerType "hd_unknown";
_marker setMarkerColor KPLIB_color_enemyActive;

private _zone = createMarker [HVT_ZONE_MARKER, _markerPosition];
_zone setMarkerShape "ELLIPSE";
_zone setMarkerBrush "FDiagonal";
_zone setMarkerSize [INFORMANT_MARKER_SIZE, INFORMANT_MARKER_SIZE];
_zone setMarkerColor KPLIB_color_enemyActive;

["KPLIB_core_event_notificationRequested", ["lib_civ_hvt_start", [markerText ([10000, _markerPosition] call KPLIB_fnc_campaign_getNearestSector)]]] call CBA_fnc_globalEvent;

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

if (!isNull _headlessClient) then {
    _group setGroupOwner (owner _headlessClient);
};

[KPLIB_fnc_civilian_updateHvtTask, 1, [_officer, _group, _vehicle, KPLIB_civinfo_task_duration]] call CBA_fnc_addPerFrameHandler;
