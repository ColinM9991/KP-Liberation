/*
    File: fn_civilian_clearIedSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Marks an IED site as made safe by the players and rewards them.

    Parameter(s):
        _site - Site [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]]
];

if (_site getVariable ["isSpent", true]) exitWith {};

_site setVariable ["isSpent", true];

{
    _x setVariable ["KPLIB_civilian_iedProp", false, true];
} forEach (_site getVariable ["charges", []]);

private _town = _site getVariable ["town", ""];

if (_town isNotEqualTo "") then {
    [IED_CLEAR_REPUTATION, _town] call KPLIB_fnc_civilian_changeReputation;
};

["KPLIB_civilian_event_iedCleared", [_site getVariable ["position", [0, 0, 0]]]] call CBA_fnc_localEvent;
