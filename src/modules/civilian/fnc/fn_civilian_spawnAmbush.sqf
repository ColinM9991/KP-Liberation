/*
    File: fn_civilian_spawnAmbush.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_ambushRequested handler. Places IEDs in a player town and hides a
        guerilla group in its buildings, which attacks once players come close.

    Parameter(s):
        _sector - Ambushed sector [STRING, defaults to ""]
        _ieds - Number of IEDs [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_ieds", 0, [0]]
];

["KPLIB_civilian_event_iedSitesRequested", [_sector, _ieds, IED_AMBUSH_RADIUS, true]] call CBA_fnc_serverEvent;

private _center = markerPos _sector;
private _ignored = GVAR(ignoredBuildings);
private _positions = [];

{
    _positions append (_x buildingPos -1);
} forEach ((_center nearObjects ["House", AMBUSH_BUILDING_RADIUS]) select {alive _x && {!((typeOf _x) in _ignored)}});

if (count _positions < AMBUSH_MIN_POSITIONS) exitWith {};

_positions = _positions call BIS_fnc_arrayShuffle;

private _group = [_center] call KPLIB_fnc_civilian_spawnGuerillaGroup;

_group setBehaviour "STEALTH";

{
    if (_forEachIndex < count _positions) then {
        _x setPos (_positions select _forEachIndex);
    };

    _x setUnitPos "UP";
    doStop _x;
} forEach (units _group);

private _ambush = [] call CBA_fnc_createNamespace;

_ambush setVariable ["group", _group];
_ambush setVariable ["sector", _sector];
_ambush setVariable ["createdAt", CBA_missionTime];

GVAR(ambushes) pushBack _ambush;

if (isNil {GVAR(ambushMachine)}) then {
    SVAR(ambushMachine, [] call KPLIB_fnc_civilian_createAmbushMachine);
};
