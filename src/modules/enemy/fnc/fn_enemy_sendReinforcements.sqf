/*
    File: fn_enemy_sendReinforcements.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends the patrols, and with some luck paratroopers, to a sector that called for
        reinforcements. The call is forgotten after a while unless another one follows.

    Parameter(s):
        _marker - Sector that called [STRING, defaults to ""]
        _tower - Radio tower sector that answered [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_tower", "", [""]]
];

if (
    !(_marker in ([] call KPLIB_fnc_campaign_getActiveSectors))
    || {_marker in GVAR(silencedSectors)}
    || {[_marker] call KPLIB_fnc_campaign_isPlayerSector}
    || {[_tower] call KPLIB_fnc_campaign_isPlayerSector}
    || {([] call KPLIB_fnc_campaign_isCapitalActive) && {([_marker] call KPLIB_fnc_campaign_getSectorType) isNotEqualTo "capital"}}
) exitWith {};

private _call = GVAR(reinforcementCall) + 1;

SVAR(reinforcementCall, _call);
SVAR(reinforcementTarget, _marker);

[] call KPLIB_fnc_enemy_routePatrols;

["KPLIB_enemy_event_reinforcementsCalled", [_marker]] call CBA_fnc_globalEvent;

if (
    (random ([] call KPLIB_fnc_enemy_getReadiness)) > REINFORCEMENT_PARATROOPER_BASE + REINFORCEMENT_PARATROOPER_FACTOR / KPLIB_param_aggressivity
    && {[] call KPLIB_fnc_core_isFlyingWeather}
) then {
    [_marker] call KPLIB_fnc_enemy_sendParatroopers;
};

["stats_reinforcements_called"] call KPLIB_fnc_campaign_addStat;

[{
    params ["_call"];

    if (GVAR(reinforcementCall) != _call || {[] call KPLIB_fnc_campaign_isCapitalActive}) exitWith {};

    SVAR(reinforcementTarget, "");

    [] call KPLIB_fnc_enemy_routePatrols;
}, [_call], REINFORCEMENT_RESET_TIME] call CBA_fnc_waitAndExecute;
