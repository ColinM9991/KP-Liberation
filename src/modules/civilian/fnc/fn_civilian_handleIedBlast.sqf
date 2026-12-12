/*
    File: fn_civilian_handleIedBlast.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs after an IED went off: the town warms to the players and the site is spent once its main charge is gone.

    Parameter(s):
        _site - Site [LOCATION, defaults to locationNull]
        _position - Position of the blast [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]],
    ["_position", [0, 0, 0], [[]], [2, 3]]
];

private _town = _site getVariable ["town", ""];

if (_town isNotEqualTo "") then {
    [IED_BLAST_REPUTATION, _town] call KPLIB_fnc_civilian_changeReputation;
};

["stats_ieds_detonated"] call KPLIB_fnc_campaign_addStat;

_site setVariable ["isTriggered", true];

if ((_site getVariable ["charges", []]) isEqualTo [] && {(_site getVariable ["mines", []]) findIf {mineActive _x} isEqualTo -1}) then {
    _site setVariable ["isSpent", true];
};
