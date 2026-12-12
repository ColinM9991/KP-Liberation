/*
    File: fn_fob_hasUpgrade.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks whether a FOB, or any FOB, has an upgrade.

    Parameter(s):
        _name     - Name of the upgrade [STRING, defaults to ""]
        _position - Position of the FOB, [] for any FOB [ARRAY, defaults to []]

    Returns:
        True when the upgrade is built [BOOL]
*/

#include "..\defines.hpp"


params [
    ["_name", "", [""]],
    ["_position", [], [[]]]
];

private _upgrades = PGVAR(upgrades, []);

if (_position isEqualTo []) exitWith {
    (_upgrades findIf {_name in _x}) > -1
};

private _index = PGVAR(fobs, []) find _position;

_index > -1 && {_name in (_upgrades param [_index, []])}
