/*
    File: fn_profile_resolveFight.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs one round of a fight between two virtual profiles and removes the one that is wiped out.

    Parameter(s):
        _first - Profile [LOCATION, defaults to locationNull]
        _second - Profile [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_first", locationNull, [locationNull]],
    ["_second", locationNull, [locationNull]]
];

private _firstDefinition = GVAR(types) get (_first getVariable ["type", ""]);
private _secondDefinition = GVAR(types) get (_second getVariable ["type", ""]);
private _firstStrength = [_first] call (_firstDefinition get "getStrength");
private _secondStrength = [_second] call (_secondDefinition get "getStrength");

{
    _x params ["_profile", "_definition", "_enemyStrength"];

    private _losses = _enemyStrength * COMBAT_LOSS_SHARE * (0.5 + random 1);

    if !([_profile, _losses] call (_definition get "takeLosses")) then {
        [_profile] call KPLIB_fnc_profile_destroy;
    };
} forEach [[_first, _firstDefinition, _secondStrength], [_second, _secondDefinition, _firstStrength]];
