/*
    File: fn_intel_dropCourierDocuments.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_courierKilled handler on the server. Leaves the documents of a killed courier for the players to recover.

    Parameter(s):
        _profile - Profile of the courier [LOCATION, defaults to locationNull]
        _position - Where the courier died [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]],
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

if (!([MISSION_COURIER] call KPLIB_fnc_intel_isTaskRunning) || {(GVAR(courier) param [0, locationNull]) isNotEqualTo _profile}) exitWith {};

private _document = createVehicle [selectRandom KPLIB_intelObjectClasses, _position, [], 2, "NONE"];

_document allowDamage false;
_document setVariable ["KPLIB_intel_courierDocument", true];

private _courier = [_profile, _document, CBA_missionTime];

SVAR(courier, _courier);

["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_COURIER_DOWN", []]] call CBA_fnc_globalEvent;
