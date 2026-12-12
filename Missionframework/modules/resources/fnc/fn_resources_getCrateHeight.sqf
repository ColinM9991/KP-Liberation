/*
    File: fn_resources_getCrateHeight.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the height at which a crate sits on a storage area.

    Parameter(s):
        _class - Classname of the crate [STRING, defaults to ""]

    Returns:
        Height above the storage [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_class", "", [""]]
];

CRATE_HEIGHTS select ((CRATE_CLASSES find _class) + 1)
