/*
    File: fn_civilian_spawnWounded.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Leaves a few wounded civilians around a liberated town. Players who treat them gain
        reputation. Each one is marked roughly on the map.

    Parameter(s):
        _sector - Liberated sector [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

if (KPLIB_c_units isEqualTo [] || {!(([_sector] call KPLIB_fnc_campaign_getSectorType) in ["capital", "city", "factory"])}) exitWith {};

private _center = markerPos _sector;
private _group = createGroup [KPLIB_side_civilian, true];

private _specs = [];

for "_index" from 1 to (WOUNDED_MIN + ceil (random WOUNDED_RANDOM)) do {
    for "_attempt" from 1 to WOUNDED_POSITION_ATTEMPTS do {
        private _candidate = _center getPos [50 + random 150, random 360];

        if (!surfaceIsWater _candidate && {!([_candidate, WOUNDED_PLAYER_CLEARANCE] call KPLIB_fnc_core_isPlayerNear)}) exitWith {
            _specs pushBack [selectRandom KPLIB_c_units, _candidate];
        };
    };
};

[_group, _specs, {
    params ["_civilian", "_sector", "_index"];

    private _position = getPosATL _civilian;

    _civilian setDir (random 360);
    {
        _civilian disableAI _x;
    } forEach WOUNDED_DISABLED_AI;
    removeAllItems _civilian;
    _civilian setDamage WOUNDED_DAMAGE;

    private _marker = createMarker [
        format ["KPLIB_civilian_wounded_%1_%2", _sector, _index],
        _position vectorAdd [(random (2 * WOUNDED_MARKER_OFFSET)) - WOUNDED_MARKER_OFFSET, (random (2 * WOUNDED_MARKER_OFFSET)) - WOUNDED_MARKER_OFFSET, 0]
    ];
    _marker setMarkerShapeLocal "ELLIPSE";
    _marker setMarkerSizeLocal [WOUNDED_MARKER_SIZE, WOUNDED_MARKER_SIZE];
    _marker setMarkerColorLocal "ColorCIV";
    _marker setMarkerAlpha 0.35;

    _civilian setVariable ["KPLIB_civilian_woundedSector", _sector];
    _civilian setVariable ["KPLIB_civilian_woundedMarker", _marker];

    GVAR(wounded) pushBack _civilian;

    ["KPLIB_core_event_animationRequested", [_civilian, selectRandom WOUNDED_ANIMATIONS]] call CBA_fnc_globalEvent;
    ["KPLIB_civilian_event_woundedSpawned", [_civilian]] call CBA_fnc_globalEvent;
}, {}, _sector] call KPLIB_fnc_core_spawnUnits;

if (isNil {GVAR(woundedMachine)}) then {
    SVAR(woundedMachine, [] call KPLIB_fnc_civilian_createWoundedMachine);
};
