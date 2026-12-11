/*
    File: fn_player_resupplySquadMember.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives a squad member the default loadout of its class and heals it when it is near a FOB or
        an AI resupply source.

    Parameter(s):
        _member - Squad member [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_member", objNull, [objNull]]
];

private _nearFob = (([] call KPLIB_fnc_fob_getFobs) findIf {_member distance _x < SQUAD_RESUPPLY_FOB_RADIUS}) > -1;
private _nearSource = (_member nearEntities [KPLIB_aiResupplySources, SQUAD_RESUPPLY_SOURCE_RADIUS]) isNotEqualTo [];

if (!_nearFob && {!_nearSource}) exitWith {
    hint localize "STR_RESUPPLY_KO";
};

_member setUnitLoadout (configOf _member);
_member setDamage 0;

hint localize "STR_RESUPPLY_OK";
