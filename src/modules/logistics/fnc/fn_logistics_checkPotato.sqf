/*
    File: fn_logistics_checkPotato.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Replaces Potato 01 a short time after it was destroyed or deleted. A wreck at the start base is removed.

    Parameter(s):
        _removed - Object that is being deleted [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_removed", objNull, [objNull]]
];

private _potato = PGVAR(potato, objNull);

if ((alive _potato && {_potato isNotEqualTo _removed}) || {GVAR(potatoRespawning)}) exitWith {};

SVAR(potatoRespawning, true);
["stats_potato_respawns"] call KPLIB_fnc_campaign_addStat;

[{
    if (_this distance startbase < STARTBASE_RADIUS) then {
        deleteVehicle _this;
    };

    [] call KPLIB_fnc_logistics_spawnPotato;
    SVAR(potatoRespawning, false);
}, _potato, POTATO_RESPAWN_DELAY] call CBA_fnc_waitAndExecute;
