/*
    File: fn_enemy_alertConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Puts a convoy that came under fire into combat and lets its troops dismount, on the machine that owns it.

    Parameter(s):
        _profile - Profile of the convoy [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

params [
    ["_profile", locationNull, [locationNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;

if (_data getOrDefault ["isAlerted", false]) exitWith {};

_data set ["isAlerted", true];

private _groups = [_profile, "groups", []] call KPLIB_fnc_profile_get;

if (_groups isEqualTo []) exitWith {};

["KPLIB_enemy_event_convoyAlerted", [_groups], leader (_groups select 0)] call CBA_fnc_targetEvent;
