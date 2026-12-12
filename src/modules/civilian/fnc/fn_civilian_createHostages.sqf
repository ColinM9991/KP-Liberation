/*
    File: fn_civilian_createHostages.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Create code of the hostages sector objective. Places civilians held by the enemy.

    Parameter(s):
        _marker - Sector [STRING, defaults to ""]
        _spot - Position [ARRAY, defaults to [0, 0, 0]]

    Returns:
        The first hostage, objNull when the preset has no civilians [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_spot", [0, 0, 0], [[]]]
];

if (KPLIB_c_units isEqualTo []) exitWith {objNull};

private _group = createGroup [KPLIB_side_civilian, true];
private _hostages = [];

for "_index" from 1 to HOSTAGE_COUNT do {
    private _hostage = [selectRandom KPLIB_c_units, _spot, _group] call KPLIB_fnc_core_createManagedUnit;

    _hostage setPosATL (_spot vectorAdd [_index - 1, 0, 0]);
    _hostage setCaptive true;
    _hostage disableAI "MOVE";
    _hostage disableAI "ANIM";
    ["KPLIB_core_event_animationRequested", [_hostage, HOSTAGE_ANIMATION]] call CBA_fnc_globalEvent;
    _hostages pushBack _hostage;
};

_hostages select 0
