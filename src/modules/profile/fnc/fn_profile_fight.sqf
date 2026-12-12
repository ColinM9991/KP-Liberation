/*
    File: fn_profile_fight.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets virtual profiles of hostile sides that meet wear each other down.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _fighters = GVAR(profiles) select {
    private _definition = GVAR(types) get (_x getVariable ["type", ""]);

    !(_x getVariable ["isReal", false]) && {"getStrength" in _definition} && {"takeLosses" in _definition}
};
private _count = count _fighters;

if (_count < 2) exitWith {};

private _positions = _fighters apply {_x getVariable ["position", [0, 0, 0]]};

{
    private _first = _x;
    private _start = _forEachIndex + 1;
    private _side = _first getVariable ["side", sideUnknown];
    private _near = (_positions select [_start, _count]) inAreaArrayIndexes [_positions select _forEachIndex, COMBAT_RANGE, COMBAT_RANGE];

    {
        private _other = _fighters select (_start + _x);

        if (
            (_side getFriend (_other getVariable ["side", sideUnknown])) < COMBAT_HOSTILE_BELOW
            && {[_first] call KPLIB_fnc_profile_exists}
            && {[_other] call KPLIB_fnc_profile_exists}
        ) then {
            [_first, _other] call KPLIB_fnc_profile_resolveFight;
        };
    } forEach _near;
} forEach _fighters;
