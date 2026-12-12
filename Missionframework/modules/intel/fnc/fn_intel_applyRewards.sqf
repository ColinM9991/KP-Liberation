/*
    File: fn_intel_applyRewards.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Pays out the rewards of a mission on the server, so every mission rewards the same way:
        "intel" adds intel, "readinessScale" multiplies the enemy readiness, "reputation" changes the civilian reputation.

    Parameter(s):
        _rewards - Rewards as [name, amount] pairs [ARRAY of ARRAYs, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_rewards", [], [[]]]
];

{
    _x params [["_name", "", [""]], ["_amount", 0, [0]]];

    switch (_name) do {
        case "intel": {
            [_amount] call KPLIB_fnc_intel_addIntel;
        };
        case "readinessScale": {
            [_amount] call KPLIB_fnc_enemy_scaleReadiness;
        };
        case "reputation": {
            [_amount] call KPLIB_fnc_civilian_changeReputation;
        };
        default {
            [format ["Unknown reward %1", _name], "INTEL"] call KPLIB_fnc_core_log;
        };
    };
} forEach _rewards;
