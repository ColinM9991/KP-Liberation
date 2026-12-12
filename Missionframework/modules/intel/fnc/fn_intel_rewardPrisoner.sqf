/*
    File: fn_intel_rewardPrisoner.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Pays the players the intel a prisoner gives up at a FOB and removes him some time later.

    Parameter(s):
        _unit - Delivered prisoner [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

private _yield = [PRISONER_YIELD, PRISONER_MILITIA_YIELD] select ((typeOf _unit) in KPLIB_o_militiaInfantry);

[_yield + round (random _yield)] call KPLIB_fnc_intel_addIntel;

["stats_prisoners_captured"] call KPLIB_fnc_campaign_addStat;

["KPLIB_core_event_notificationRequested", ["lib_intel_prisoner", []]] call CBA_fnc_globalEvent;

[{
    deleteVehicle _this;
}, _unit, PRISONER_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;
