/*
    File: fn_civilian_handleCapture.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_sectorCaptured handler on the server. Settles the reputation for the
        liberated sector, may leave wounded civilians behind and keeps the sector free of ambushes
        for a while.

    Parameter(s):
        _sector - Captured sector [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

[_sector] call KPLIB_fnc_civilian_rewardLiberation;

if ((random 100) <= KPLIB_cr_wounded_chance || {count ([] call KPLIB_fnc_campaign_getPlayerSectors) == 1}) then {
    [_sector] call KPLIB_fnc_civilian_spawnWounded;
};

GVAR(blockedSectors) set [_sector, CBA_missionTime];
