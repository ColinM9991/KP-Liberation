/*
    File: fn_enemy_getInstallationTitle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the stringtable key of the name of an installation kind.

    Parameter(s):
        _kind - Name of the kind [STRING, defaults to ""]

    Returns:
        Stringtable key, "" for an unknown kind [STRING]
*/

#include "..\defines.hpp"

params [
    ["_kind", "", [""]]
];

(GVAR(installationKinds) getOrDefault [_kind, createHashMap]) getOrDefault ["title", ""]
