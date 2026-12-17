/*
    File: fn_civilian_populateSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_populationRequested handler. Spawns the civilians and guerillas of an activated sector and asks the server for its IEDs.

    Parameter(s):
        _sector     - Activated sector [STRING, defaults to ""]
        _reputation - Reputation of the players in the sector [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_reputation", 0, [0]]
];

private _units = [];
private _steps = [];

GVAR(sectorUnits) set [_sector, _units];
GVAR(populationSteps) set [_sector, _steps];

if (KPLIB_use_liberation_civilians && {KPLIB_param_civActivity > 0}) then {
    for "_civilian" from 1 to ([_sector] call KPLIB_fnc_civilian_getSectorCivilianCount) do {
        _steps pushBack [KPLIB_fnc_civilian_spawnSectorCivilian, [_sector, _units]];
    };
};

if (([_sector] call KPLIB_fnc_campaign_getSectorType) in ["capital", "city", "factory"]) then {
    ([_sector, _reputation] call KPLIB_fnc_civilian_getSectorIedPlan) params ["_iedCount", "_iedMinRadius", "_iedRadius"];

    ["KPLIB_civilian_event_iedSitesRequested", [_sector, _iedCount, _iedRadius, false, _iedMinRadius]] call CBA_fnc_serverEvent;

    if ((random 100) <= KPLIB_resistance_sector_chance && {([] call KPLIB_fnc_civilian_getReputationTier) > 0}) then {
        _steps pushBack [KPLIB_fnc_civilian_spawnSectorGuerilla, [_sector]];
    };
};

[_steps] call KPLIB_fnc_core_runSteps;
