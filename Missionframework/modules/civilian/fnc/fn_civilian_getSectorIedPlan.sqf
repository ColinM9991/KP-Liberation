/*
    File: fn_civilian_getSectorIedPlan.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Decides how many IEDs are placed around an activated town and how far out.

    Parameter(s):
        _sector     - Sector marker [STRING, defaults to ""]
        _reputation - Reputation of the players in the sector [NUMBER, defaults to 0]

    Returns:
        Number of IEDs and placement radius [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_reputation", 0, [0]]
];

if (_reputation >= 0 || {KPLIB_param_iedDensity isEqualTo 0}) exitWith {[0, 0]};

(switch ([_sector] call KPLIB_fnc_campaign_getSectorType) do {
    case "capital": {[2, 4, 16, 200]};
    case "city": {[0, 4, 12, 120]};
    default {[0, 3, 8, 120]};
}) params ["_base", "_dice", "_limit", "_radius"];

private _count = (round (_base + (ceil (random _dice)) * (round (_reputation / IED_REPUTATION_STEP)) * KPLIB_param_difficulty)) min _limit;

[_count max 0, _radius]
