/*
    File: fn_intel_getFobTemplates.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lists the FOB templates that fit the enemy preset.

    Parameter(s):
        None

    Returns:
        Template files [ARRAY]
*/

#include "..\defines.hpp"

(switch (KPLIB_presetEnemy) do {
    case 1: {["apex", 5]};
    case 12: {["unsung", 5]};
    default {["default", 10]};
}) params ["_folder", "_count"];

private _templates = [];

for "_number" from 1 to _count do {
    _templates pushBack (format [FOB_HUNT_TEMPLATE, _folder, _number]);
};

_templates
