/*
    File: fn_enemy_retirePatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Ends the patrol of a slot and lets the slot rest before it may send out the next one.

    Parameter(s):
        _patrol - Patrol slot [LOCATION, defaults to locationNull]
        _delete - Delete what is left of the patrol [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_patrol", locationNull, [locationNull]],
    ["_delete", false, [false]]
];

if (_delete) then {
    {
        if (!isNull (objectParent _x)) then {
            [objectParent _x] call KPLIB_fnc_enemy_cleanVehicle;
        };

        deleteVehicle _x;
    } forEach (units (_patrol getVariable "group"));
};

private _rest = [PATROL_REST_TIME / KPLIB_param_difficulty, 0] select ([] call KPLIB_fnc_campaign_isCapitalActive);

_patrol setVariable ["group", grpNull];
_patrol setVariable ["readyAt", CBA_missionTime + _rest + random PATROL_START_DELAY];
