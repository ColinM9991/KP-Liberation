/*
    File: fn_civilian_freeHostages.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets the hostages of a sector go once the players freed them and raises the reputation of the town.

    Parameter(s):
        _marker - Sector [STRING, defaults to ""]
        _position - Position of the hostages [ARRAY, defaults to [0, 0, 0]]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_marker", "", [""]],
    ["_position", [0, 0, 0], [[]]]
];

{
    deleteVehicle _x;
} forEach ((_position nearEntities ["Man", 5]) select {captive _x && {(side group _x) isEqualTo KPLIB_side_civilian}});

[HOSTAGE_REPUTATION, [_position] call KPLIB_fnc_civilian_getTown] call KPLIB_fnc_civilian_changeReputation;

["KPLIB_intel_event_warningIssued", ["STR_OBJECTIVE_HOSTAGES_FREED", [markerText _marker]]] call CBA_fnc_globalEvent;
