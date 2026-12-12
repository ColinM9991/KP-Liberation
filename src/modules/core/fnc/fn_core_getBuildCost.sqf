/*
    File: fn_core_getBuildCost.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the build cost of a vehicle or building of the player preset.

    Parameter(s):
        _class - Class name in config case [STRING, defaults to ""]

    Returns:
        Supplies, ammo and fuel, all 0 for a class that is not buildable [ARRAY]
*/

params [
    ["_class", "", [""]]
];

if (isNil "KPLIB_buildCosts") then {
    KPLIB_buildCosts = createHashMapFromArray (
        (KPLIB_b_vehLight + KPLIB_b_vehHeavy + KPLIB_b_vehAir + KPLIB_b_vehStatic + KPLIB_b_vehSupport + KPLIB_b_objectsDeco) apply {[_x select 0, _x select [1, 3]]}
    );
};

KPLIB_buildCosts getOrDefault [_class, [0, 0, 0]]
