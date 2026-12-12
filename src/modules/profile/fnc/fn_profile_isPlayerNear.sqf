/*
    File: fn_profile_isPlayerNear.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a living player is within a distance of a profile.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _range - Distance in metres [NUMBER, defaults to 0]

    Returns:
        A player is near [BOOL]
*/

params [
    ["_profile", locationNull, [locationNull]],
    ["_range", 0, [0]]
];

([_profile getVariable ["position", [0, 0, 0]], _range] call KPLIB_fnc_core_getNearbyPlayers) isNotEqualTo []
