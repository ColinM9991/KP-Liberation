/*
    File: fn_fob_setAttacked.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a FOB to or removes it from the list of FOBs under attack.

    Parameter(s):
        _site - FOB namespace [LOCATION, defaults to locationNull]
        _attacked - True when the attack starts, false when it ends [BOOL, defaults to true]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]],
    ["_attacked", true, [true]]
];

private _position = SITE_POSITION(_site);
private _attacks = PGVAR(attacks, []) select {(_x select 0) isNotEqualTo _position};

if (_attacked) then {
    _attacks pushBack [_position, CBA_missionTime + KPLIB_vulnerability_timer];
};

PSVAR(attacks, _attacks);
["KPLIB_fob_event_attacksChanged", [_attacks]] call CBA_fnc_globalEvent;

if (_attacked) then {
    ["KPLIB_fob_event_attacked", [_position, [_position] call KPLIB_fnc_fob_getName]] call CBA_fnc_globalEvent;
};
