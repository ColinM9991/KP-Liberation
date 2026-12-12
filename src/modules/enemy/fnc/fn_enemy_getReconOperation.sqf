/*
    File: fn_enemy_getReconOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the definition of the recon operation: a light patrol that searches the ground the players hold or were seen on.

    Parameter(s):
        None

    Returns:
        Operation definition [HASHMAP]
*/

#include "..\defines.hpp"

createHashMapFromArray [
    ["cost", RECON_COST],
    ["getPreparation", {RECON_PREPARATION}],
    ["getTargets", {
        if ([GVAR(recon) param [0, locationNull]] call KPLIB_fnc_profile_exists) exitWith {[]};

        (([] call KPLIB_fnc_campaign_getPlayerSectors) apply {[markerPos _x]}) + ((values GVAR(sightings)) apply {[_x select 1]})
    }],
    ["getScore", {RECON_SCORE * (1 + random 1)}],
    ["launch", {
        params [["_target", [], [[]]]];
        _target params [["_position", [0, 0, 0], [[]]]];

        private _origins = ([] call KPLIB_fnc_campaign_getEnemySectors) apply {[(markerPos _x) distance2D _position, _x]};

        if (_origins isEqualTo [] || {[GVAR(recon) param [0, locationNull]] call KPLIB_fnc_profile_exists}) exitWith {false};

        _origins sort true;

        private _origin = markerPos ((_origins select 0) select 1);
        private _route = ([0, 120, 240] apply {_position getPos [RECON_SPREAD * (0.5 + random 0.5), _x + random 60]}) + [_origin];
        private _data = createHashMapFromArray [["vehicle", KPLIB_o_mrap], ["vehicleDamage", 0]];
        private _profile = [PATROL_PROFILE_TYPE, KPLIB_side_enemy, _origin, _route, PATROL_SPEED_VEHICLE, _data] call KPLIB_fnc_profile_create;

        private _recon = [_profile, CBA_missionTime];

        SVAR(recon, _recon);

        !isNull _profile
    }]
]
