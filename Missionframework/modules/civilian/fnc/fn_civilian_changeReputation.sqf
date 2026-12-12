/*
    File: fn_civilian_changeReputation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Changes the civilian reputation on the server and sets the standing of the resistance to match.
        When a town is given, the change counts a second time for that town alone, so the people there
        remember what happened on their doorstep.

    Parameter(s):
        _amount - Reputation to add, negative to lose [NUMBER, defaults to 0]
        _town - Sector marker of the town it happened in [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_amount", 0, [0]],
    ["_town", "", [""]]
];

if (!isServer) exitWith {};

private _reputation = REPUTATION_MIN max ((PGVAR(reputation, 0) + _amount) min REPUTATION_MAX);

PSVAR(reputation, _reputation);

if (_town isNotEqualTo "") then {
    private _local = (GVAR(townReputation) getOrDefault [_town, 0]) + _amount;

    GVAR(townReputation) set [_town, REPUTATION_MIN max (_local min REPUTATION_MAX)];
};

[] call KPLIB_fnc_civilian_applyReputation;

if (KPLIB_civrep_debug) then {
    [format ["Reputation changed by %1 to %2 (town %3)", _amount, _reputation, _town], "CIVREP"] call KPLIB_fnc_core_log;
};
