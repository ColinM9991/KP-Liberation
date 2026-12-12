/*
    File: fn_profile_exists.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a profile is still around, as data or as a spawned group.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        The profile exists [BOOL]
*/

params [
    ["_profile", locationNull, [locationNull]]
];


!isNull _profile && {!(_profile getVariable ["removed", true])}
