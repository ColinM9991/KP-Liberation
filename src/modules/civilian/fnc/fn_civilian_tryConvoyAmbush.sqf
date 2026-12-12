/*
    File: fn_civilian_tryConvoyAmbush.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_logistics_event_convoyAdvanced handler on the server. While the civilians are hostile
        a loaded logistics convoy may run into a guerilla ambush on its way.

    Parameter(s):
        _convoy - Convoy that advanced on its route [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]]
];

if (([] call KPLIB_fnc_civilian_getReputation) > REPUTATION_HOSTILE) exitWith {};
if !([_convoy] call KPLIB_fnc_logistics_canBeAmbushed) exitWith {};

private _chance = KPLIB_convoy_ambush_chance;

if (_chance > 0) then {
    _chance = _chance + ([] call KPLIB_fnc_civilian_getReputationTier);
};

if ((round (random 100)) > _chance) exitWith {};

private _road = [[_convoy] call KPLIB_fnc_logistics_getConvoyPosition, CONVOY_AMBUSH_ROAD_RADIUS, []] call BIS_fnc_nearestRoad;

if (isNull _road) exitWith {};

([_convoy] call KPLIB_fnc_logistics_ambushConvoy) params ["_trucks", "_cargo"];

[_trucks, _cargo, _road] call KPLIB_fnc_civilian_spawnConvoyAmbush;
