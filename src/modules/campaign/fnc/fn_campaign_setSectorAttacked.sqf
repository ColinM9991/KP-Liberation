/*
    File: fn_campaign_setSectorAttacked.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a sector to or removes it from the list of sectors under attack.

    Parameter(s):
        _sector - Sector namespace [LOCATION, defaults to locationNull]
        _attacked - True when the attack starts, false when it ends [BOOL, defaults to true]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", locationNull, [locationNull]],
    ["_attacked", true, [true]]
];

private _marker = SECTOR_MARKER(_sector);
private _attacks = PGVAR(attacks, []) select {(_x select 0) isNotEqualTo _marker};

if (_attacked) then {
    _attacks pushBack [_marker, CBA_missionTime + KPLIB_vulnerability_timer];
};

PSVAR(attacks, _attacks);
["KPLIB_campaign_event_attacksChanged", [_attacks]] call CBA_fnc_globalEvent;

if (_attacked) then {
    ["KPLIB_campaign_event_sectorAttacked", [_marker]] call CBA_fnc_globalEvent;
};
