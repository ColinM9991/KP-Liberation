/*
    File: fn_enemy_retirePatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Ends the patrol of a slot, removes what is left of it and lets the slot rest before it may send out the next one.

    Parameter(s):
        _patrol - Patrol slot [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_patrol", locationNull, [locationNull]]
];

[_patrol getVariable ["profile", locationNull]] call KPLIB_fnc_profile_remove;

private _rest = [PATROL_REST_TIME / KPLIB_param_difficulty, 0] select ([] call KPLIB_fnc_campaign_isCapitalActive);

_patrol setVariable ["profile", locationNull];
_patrol setVariable ["readyAt", CBA_missionTime + _rest + random PATROL_START_DELAY];
