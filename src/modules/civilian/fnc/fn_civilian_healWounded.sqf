/*
    File: fn_civilian_healWounded.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets a treated civilian get up again and rewards the players with reputation.

    Parameter(s):
        _civilian - Treated civilian [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_civilian", objNull, [objNull]]
];

(_civilian getVariable ["KPLIB_civilian_woundedMarker", ""]) setMarkerAlpha 0;

["KPLIB_core_event_animationRequested", [_civilian, WOUNDED_HEALED_ANIMATION]] call CBA_fnc_globalEvent;

[{
    private _civilian = _this;

    {
        _civilian enableAI _x;
    } forEach WOUNDED_DISABLED_AI;
}, _civilian, WOUNDED_RECOVERY_DELAY] call CBA_fnc_waitAndExecute;

["KPLIB_civilian_event_message", ["STR_CR_HEALMSG", [name _civilian]]] call CBA_fnc_globalEvent;
[KPLIB_cr_wounded_gain, [getPosATL _civilian] call KPLIB_fnc_civilian_getTown] call KPLIB_fnc_civilian_changeReputation;

["stats_civilians_healed"] call KPLIB_fnc_campaign_addStat;
