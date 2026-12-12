/*
    File: fn_civilian_getIedProp.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the suspicious object next to a road the player stands at.

    Parameter(s):
        None

    Returns:
        Object, objNull when none is in reach [OBJECT]
*/

#include "..\defines.hpp"

private _cache = GVAR(iedPropCache);

if (time - (_cache param [0, -1]) < IED_SEARCH_CACHE) exitWith {_cache param [1, objNull]};

private _object = objNull;

if (alive player && {isNull (objectParent player)}) then {
    _object = ((nearestObjects [player, [], IED_SEARCH_RANGE]) select {_x getVariable ["KPLIB_civilian_iedProp", false]}) param [0, objNull];
};

private _entry = [time, _object];

SVAR(iedPropCache, _entry);

_object
