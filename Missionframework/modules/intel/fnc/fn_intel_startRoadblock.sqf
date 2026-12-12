/*
    File: fn_intel_startRoadblock.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts roadblock duty: the players man a checkpoint on a road near the front and search the cars that pass.

    Parameter(s):
        _spawn - Not used, the checkpoint is placed in a player sector [STRING, defaults to ""]

    Returns:
        Mission was set up [BOOL]
*/

#include "..\defines.hpp"

private _enemySectors = ([] call KPLIB_fnc_campaign_getEnemySectors) apply {markerPos _x};
private _candidates = [];

{
    private _center = markerPos _x;
    private _roads = _center nearRoads ROADBLOCK_ROAD_RANGE;

    if (_roads isNotEqualTo [] && {_enemySectors isNotEqualTo []} && {([_x] call KPLIB_fnc_campaign_getSectorType) isNotEqualTo "tower"}) then {
        _candidates pushBack [selectMin (_enemySectors apply {_x distance2D _center}), _x, getPosATL (selectRandom _roads)];
    };
} forEach ([] call KPLIB_fnc_campaign_getPlayerSectors);

if (_candidates isEqualTo []) exitWith {false};

_candidates sort true;

(_candidates select 0) params ["", "_sector", "_position"];

private _roadblock = createHashMapFromArray [
    ["position", _position],
    ["sector", _sector],
    ["endsAt", CBA_missionTime + ROADBLOCK_DURATION],
    ["nextCarAt", CBA_missionTime + ROADBLOCK_CAR_INTERVAL],
    ["attackAt", [-1, CBA_missionTime + ROADBLOCK_DURATION * (0.3 + random 0.5)] select ((random 100) < ROADBLOCK_ATTACK_CHANCE)],
    ["cars", []]
];

SVAR(roadblock, _roadblock);

private _marker = createMarker [format ["%1_%2", MISSION_MARKER, MISSION_ROADBLOCK], _position];

_marker setMarkerTypeLocal "hd_flag";
_marker setMarkerColorLocal "ColorBLUFOR";
_marker setMarkerText (localize "STR_SECONDARY_ROADBLOCK_MARKER");

["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_ROADBLOCK_START", [markerText _sector]]] call CBA_fnc_globalEvent;

[KPLIB_fnc_intel_updateRoadblock, ROADBLOCK_INTERVAL] call CBA_fnc_addPerFrameHandler;

true
