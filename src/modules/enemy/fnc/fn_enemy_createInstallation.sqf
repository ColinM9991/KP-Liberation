/*
    File: fn_enemy_createInstallation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets up an installation outside an enemy sector, on the side that faces the players.

    Parameter(s):
        _marker - Enemy sector the installation belongs to [STRING, defaults to ""]
        _kind - Registered kind of installation [STRING, defaults to ""]

    Returns:
        The installation was set up [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_kind", "", [""]]
];

if !(_kind in GVAR(installationKinds)) exitWith {false};

private _definition = GVAR(installationKinds) get _kind;
private _center = markerPos _marker;
private _front = [_center] call KPLIB_fnc_enemy_getNearestObjective;

if (_front isEqualTo []) exitWith {false};

private _direction = _center getDir _front;
private _position = _center getPos [INSTALLATION_DISTANCE, _direction];

if (_definition getOrDefault ["onRoad", false]) then {
    private _roads = _position nearRoads INSTALLATION_SEARCH_RANGE;

    _position = if (_roads isEqualTo []) then [{[]}, {getPosATL (selectRandom _roads)}];
} else {
    _position = _position findEmptyPosition [0, INSTALLATION_SEARCH_RANGE, INSTALLATION_FOOTPRINT];
};

if (_position isEqualTo [] || {surfaceIsWater _position}) exitWith {false};

private _data = createHashMapFromArray [
    ["kind", _kind],
    ["sector", _marker],
    ["direction", _direction],
    ["crew", count (_definition getOrDefault ["statics", []])],
    ["guards", INSTALLATION_GUARDS],
    ["isRevealed", false]
];
private _profile = [INSTALLATION_PROFILE_TYPE, KPLIB_side_enemy, _position, [], 0, _data] call KPLIB_fnc_profile_create;

if (isNull _profile) exitWith {false};

["KPLIB_enemy_event_installationBuilt", [_kind, _marker, _position]] call CBA_fnc_localEvent;

true
