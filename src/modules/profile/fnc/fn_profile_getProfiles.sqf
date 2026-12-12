/*
    File: fn_profile_getProfiles.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lists the profiles of a type.

    Parameter(s):
        _type - Registered type, "" for every type [STRING, defaults to ""]

    Returns:
        Profiles [ARRAY of LOCATIONs]
*/

#include "..\defines.hpp"

params [
    ["_type", "", [""]]
];

if (_type isEqualTo "") exitWith {+GVAR(profiles)};

GVAR(profiles) select {(_x getVariable ["type", ""]) isEqualTo _type}
