/*
    File: fn_enemy_planPatrolJob.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Picks the next job of a patrol from what the enemy needs near it.

    Parameter(s):
        _profile - Patrol profile [LOCATION, defaults to locationNull]

    Returns:
        Job in the format of KPLIB_fnc_enemy_getPatrolJob [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _origin = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;
private _reinforcementTarget = GVAR(reinforcementTarget);

if (_reinforcementTarget isNotEqualTo "") exitWith {
    ["reinforce", markerPos _reinforcementTarget, -1, CBA_missionTime, _reinforcementTarget]
};

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _isHelicopter = (_data getOrDefault ["vehicle", ""]) in KPLIB_o_helicopters;
private _jobs = [["patrol", _origin, -1, CBA_missionTime, ""]];
private _weights = [JOB_WEIGHT_PATROL];

private _sightings = (values GVAR(sightings)) select {
    CBA_missionTime - (_x select 0) < KNOWLEDGE_MEMORY
    && {_origin distance2D (_x select 1) < JOB_RANGE}
};

if (_sightings isNotEqualTo []) then {
    private _distances = _sightings apply {_origin distance2D (_x select 1)};
    private _sighting = (_sightings select (_distances find (selectMin _distances))) select 1;

    _jobs pushBack ["investigate", [_sighting select 0, _sighting select 1, 0], -1, CBA_missionTime, ""];
    _weights pushBack JOB_WEIGHT_INVESTIGATE;
};

if (_isHelicopter) exitWith {_jobs selectRandomWeighted _weights};

private _records = GVAR(garrisonRecords);
private _weakSectors = (keys _records) select {
    ((_records get _x) select 0) < JOB_RESUPPLY_THRESHOLD
    && {_origin distance2D (markerPos _x) < JOB_RANGE}
    && {!([_x] call KPLIB_fnc_campaign_isPlayerSector)}
};

if (_weakSectors isNotEqualTo []) then {
    private _factors = _weakSectors apply {(_records get _x) select 0};
    private _marker = _weakSectors select (_factors find (selectMin _factors));

    _jobs pushBack ["resupply", markerPos _marker, -1, CBA_missionTime, _marker];
    _weights pushBack JOB_WEIGHT_RESUPPLY;
};

private _convoys = (([CONVOY_PROFILE_TYPE] call KPLIB_fnc_profile_getProfiles) + ([TRANSFER_PROFILE_TYPE] call KPLIB_fnc_profile_getProfiles)) select {
    _origin distance2D ([_x, "position", [0, 0, 0]] call KPLIB_fnc_profile_get) < JOB_ESCORT_RANGE
};

if (_convoys isNotEqualTo []) then {
    private _convoyData = [selectRandom _convoys, "data", createHashMap] call KPLIB_fnc_profile_get;

    _jobs pushBack ["escort", _convoyData getOrDefault ["destination", _origin], -1, CBA_missionTime, ""];
    _weights pushBack JOB_WEIGHT_ESCORT;
};

private _checkpoint = [_origin] call KPLIB_fnc_enemy_getCheckpointPosition;

if (_checkpoint isNotEqualTo []) then {
    _jobs pushBack ["checkpoint", _checkpoint, -1, CBA_missionTime, ""];
    _weights pushBack JOB_WEIGHT_CHECKPOINT;
};

_jobs selectRandomWeighted _weights
