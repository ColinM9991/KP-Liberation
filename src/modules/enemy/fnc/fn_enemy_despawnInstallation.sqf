/*
    File: fn_enemy_despawnInstallation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Despawn code of the installation profiles. Stores who is left at an installation and takes it out of the world.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _group - First living group of the installation [GROUP, defaults to grpNull]

    Returns:
        The installation still stands [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]],
    ["_group", grpNull, [grpNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;

if (_data getOrDefault ["isAbandoned", false]) exitWith {false};

private _groups = [_profile, "groups", []] call KPLIB_fnc_profile_get;
private _isLeft = [_profile, _groups] call KPLIB_fnc_enemy_isInstallationAlive;
private _survivors = [];

{
    _survivors append ((units _x) select {alive _x});
} forEach _groups;

private _crew = _survivors select {!isNull (objectParent _x)};

_data set ["crew", count _crew];
_data set ["guards", (count _survivors) - (count _crew)];

(GVAR(installationObjects) getOrDefault [_data getOrDefault ["sector", ""], [objNull, []]]) params ["", "_objects"];

{
    deleteVehicleCrew _x;
    deleteVehicle _x;
} forEach _objects;

{
    {
        deleteVehicle _x;
    } forEach (units _x);
} forEach _groups;

GVAR(installationObjects) deleteAt (_data getOrDefault ["sector", ""]);

_isLeft
