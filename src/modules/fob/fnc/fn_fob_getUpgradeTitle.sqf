/*
    File: fn_fob_getUpgradeTitle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the build menu name of an upgrade building.

    Parameter(s):
        _class - Class of the building [STRING, defaults to ""]

    Returns:
        Localized name, "" when the class is no upgrade building [STRING]
*/

#include "..\defines.hpp"

params [
    ["_class", "", [""]]
];

private _name = UPGRADE_CLASSES getOrDefault [[_class] call KPLIB_fnc_core_getConfigCase, ""];

if (_name isEqualTo "") exitWith {""};

localize ((UPGRADE_TYPES get _name) select 1)
