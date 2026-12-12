/*
    File: fn_enemy_weakenInstallation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Takes the losses of a fight between virtual groups out of an installation.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _losses - Strength that is lost [NUMBER, defaults to 0]

    Returns:
        The installation still stands [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]],
    ["_losses", 0, [0]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _definition = GVAR(installationKinds) getOrDefault [_data getOrDefault ["kind", ""], createHashMap];
private _guards = _data getOrDefault ["guards", 0];
private _crew = _data getOrDefault ["crew", 0];
private _lostGuards = (floor _losses) min _guards;
private _lostCrew = (floor ((_losses - _lostGuards) / INSTALLATION_CREW_STRENGTH)) min _crew;

_data set ["guards", _guards - _lostGuards];
_data set ["crew", _crew - _lostCrew];

(_definition getOrDefault ["structure", ""]) isNotEqualTo "" || {_guards - _lostGuards + _crew - _lostCrew > 0}
