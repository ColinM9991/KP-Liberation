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

{
    private _first = _x;
    private _side = _first getVariable ["side", sideUnknown];
    private _position = _first getVariable ["position", [0, 0, 0]];

    {
        if (
            [_first] call KPLIB_fnc_profile_exists
            && {[_x] call KPLIB_fnc_profile_exists}
            && {(_side getFriend (_x getVariable ["side", sideUnknown])) < COMBAT_HOSTILE_BELOW}
            && {_position distance2D (_x getVariable ["position", [0, 0, 0]]) < COMBAT_RANGE}
        ) then {
            [_first, _x] call KPLIB_fnc_profile_resolveFight;
        };
    } forEach (_fighters select [_forEachIndex + 1, _count]);
} forEach _fighters;
