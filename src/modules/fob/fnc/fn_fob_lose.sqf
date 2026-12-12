/*
    File: fn_fob_lose.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Hands an overrun FOB to the enemy: its buildings are destroyed, it leaves the registry and the loss is announced and saved.

    Parameter(s):
        _site - FOB namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]]
];

private _position = SITE_POSITION(_site);
private _name = [_position] call KPLIB_fnc_fob_getName;

[_position] call KPLIB_fnc_fob_destroy;
[_position] call KPLIB_fnc_fob_remove;
["stats_fobs_lost"] call KPLIB_fnc_campaign_addStat;
["STR_JOURNAL_FOB_LOST", [_name]] call KPLIB_fnc_campaign_addJournalEntry;

["KPLIB_fob_event_lost", [_position, _name]] call CBA_fnc_globalEvent;

[] call KPLIB_fnc_persistence_save;
