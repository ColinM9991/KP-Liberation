/*
    File: fn_civilian_retirePatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes what is left of the traffic of a slot and lets the slot rest.

    Parameter(s):
        _patrol - Traffic slot [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_patrol", locationNull, [locationNull]]
];

[_patrol getVariable ["profile", locationNull]] call KPLIB_fnc_profile_remove;

_patrol setVariable ["profile", locationNull];
_patrol setVariable ["readyAt", CBA_missionTime + PATROL_REST_MIN + random PATROL_REST_RANDOM];
