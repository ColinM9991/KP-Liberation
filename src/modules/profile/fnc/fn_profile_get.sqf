/*
    File: fn_profile_get.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reads a value of a profile: "type", "side", "position", "route", "routeIndex", "speed", "data", "group", "groups" or "isReal".

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _key - Name of the value [STRING, defaults to ""]
        _default - Value returned when the profile does not have it [ANY, defaults to nil]

    Returns:
        The value [ANY]
*/

params [
    ["_profile", locationNull, [locationNull]],
    ["_key", "", [""]],
    "_default"
];

_profile getVariable [_key, _default]
