/*
    File: fn_intel_reportInstallation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells the players of an enemy installation: when it is found, with a map marker, and when it is destroyed, with the reward.

    Parameter(s):
        _kind - Kind of installation [STRING, defaults to ""]
        _sector - Sector the installation belongs to [STRING, defaults to ""]
        _position - Position of the installation [ARRAY, defaults to [0, 0, 0]]
        _isDestroyed - The installation was destroyed [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_kind", "", [""]],
    ["_sector", "", [""]],
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_isDestroyed", false, [false]]
];

private _texts = [localize ([_kind] call KPLIB_fnc_enemy_getInstallationTitle), markerText _sector];

if (!_isDestroyed) exitWith {
    [_kind, _sector, _position] call KPLIB_fnc_intel_markInstallation;

    ["KPLIB_intel_event_warningIssued", ["STR_INTEL_INSTALLATION_FOUND", _texts]] call CBA_fnc_globalEvent;
};

deleteMarker (INSTALLATION_MARKER_PREFIX + _sector);

[INSTALLATION_INTEL] call KPLIB_fnc_intel_addIntel;
["STR_JOURNAL_INSTALLATION_DESTROYED", _texts] call KPLIB_fnc_campaign_addJournalEntry;

["KPLIB_intel_event_warningIssued", ["STR_INTEL_INSTALLATION_DESTROYED", _texts + [INSTALLATION_INTEL]]] call CBA_fnc_globalEvent;
