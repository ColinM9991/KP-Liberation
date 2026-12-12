/*
    File: fn_logistics_ambushConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Takes a convoy that was ambushed off the road: its trucks and cargo are lost and no other
        convoy is ambushed until KPLIB_civilian_event_convoyAmbushEnded.

    Parameter(s):
        _convoy - Convoy [ARRAY, defaults to []]

    Returns:
        Lost trucks and cargo as [trucks, [supplies, ammo, fuel]] [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]]
];

private _lost = [_convoy select CONVOY_TRUCKS, +(_convoy select CONVOY_LOADED)];

SVAR(ambushActive, true);

[_convoy, false] call KPLIB_fnc_logistics_resetConvoy;

_lost
