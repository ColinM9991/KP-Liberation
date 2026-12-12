/*
    File: fn_fob_registerUpgrade.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers a building that upgrades the FOB it stands in.

    Parameter(s):
        _name         - Name of the upgrade [STRING, defaults to ""]
        _variable     - Global variable that holds the building class, as presets set it [STRING, defaults to ""]
        _title        - Stringtable key of the name in the build menu [STRING, defaults to ""]
        _defaultClass - Building class when the preset sets none [STRING, defaults to ""]
        _defaultCost  - [supplies, ammo, fuel] of the default building [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_name", "", [""]],
    ["_variable", "", [""]],
    ["_title", "", [""]],
    ["_defaultClass", "", [""]],
    ["_defaultCost", [], [[]]]
];

if (_name isEqualTo "" || {_variable isEqualTo ""}) exitWith {};

UPGRADE_TYPES set [_name, [_variable, _title, _defaultClass, _defaultCost]];
