/*
    File: fn_enemy_updateKnowledge.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Forgets old sightings, lets the enemy find the FOBs its groups pass or see players at, calls back a recon patrol that is done and runs the installations.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _sightings = GVAR(sightings);

{
    if (CBA_missionTime - (_y select 0) > KNOWLEDGE_MEMORY) then {
        _sightings deleteAt _x;
    };
} forEach +_sightings;

private _fobs = [] call KPLIB_fnc_fob_getFobs;
private _known = GVAR(knownFobs) select {
    private _fob = _x;

    (_fobs findIf {(_x distance2D _fob) < KNOWLEDGE_FOB_TOLERANCE}) > -1
};
private _watched = ((values _sightings) apply {_x select 1}) + ((
    ([PATROL_PROFILE_TYPE] call KPLIB_fnc_profile_getProfiles) + ([BATTLEGROUP_PROFILE_TYPE] call KPLIB_fnc_profile_getProfiles)
) apply {[_x, "position", [0, 0, 0]] call KPLIB_fnc_profile_get});

SVAR(knownFobs, _known);

{
    private _fob = _x;

    if (!([_fob] call KPLIB_fnc_enemy_isFobKnown) && {(_watched findIf {(_x distance2D _fob) < KNOWLEDGE_FOB_RANGE}) > -1}) then {
        _known pushBack _fob;

        ["KPLIB_enemy_event_fobDiscovered", [_fob]] call CBA_fnc_localEvent;
    };
} forEach _fobs;

[] call KPLIB_fnc_enemy_updateInstallations;

GVAR(recon) params [["_profile", locationNull, [locationNull]], ["_startedAt", 0, [0]]];

if (
    [_profile] call KPLIB_fnc_profile_exists
    && {CBA_missionTime - _startedAt > RECON_LIFETIME}
    && {!([_profile, "isReal", false] call KPLIB_fnc_profile_get)}
) then {
    [_profile] call KPLIB_fnc_profile_remove;
};
