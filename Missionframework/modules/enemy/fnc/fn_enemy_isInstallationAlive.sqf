/*
    File: fn_enemy_isInstallationAlive.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a spawned installation still stands: its structure when it has one, otherwise anybody of its crew and guards.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _groups - Groups of the installation [ARRAY of GROUPs, defaults to []]

    Returns:
        The installation stands [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]],
    ["_groups", [], [[]]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _definition = GVAR(installationKinds) getOrDefault [_data getOrDefault ["kind", ""], createHashMap];

if ((_definition getOrDefault ["structure", ""]) isNotEqualTo "") exitWith {
    alive ((GVAR(installationObjects) getOrDefault [_data getOrDefault ["sector", ""], [objNull, []]]) select 0)
};

(_groups findIf {((units _x) findIf {alive _x}) > -1}) > -1
