/*
    File: fn_civilian_getIgnoredBuildings.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Loads the building classes of this map that do not count as civilian buildings.

    Parameter(s):
        None

    Returns:
        Building classes [ARRAY]
*/

#include "..\defines.hpp"

private _aliases = createHashMapFromArray [
    ["chernarus_summer", "chernarus"],
    ["chernarus_winter", "chernarus"],
    ["cup_chernarus_a3", "chernarus2020"]
];

private _world = toLowerANSI worldName;
private _file = format [IGNORED_BUILDINGS_FILE, _aliases getOrDefault [_world, _world]];

if !(fileExists _file) then {
    _file = format [IGNORED_BUILDINGS_FILE, IGNORED_BUILDINGS_DEFAULT];
};

call compile preprocessFileLineNumbers _file
