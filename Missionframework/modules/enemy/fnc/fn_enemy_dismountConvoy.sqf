/*
    File: fn_enemy_dismountConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_convoyAlerted handler. Lets the troops of a convoy dismount and fight.

    Parameter(s):
        _groups - Convoy group and troop group [ARRAY of GROUPs, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_groups", [], [[]]]
];

_groups params [["_convoy", grpNull, [grpNull]], ["_troops", grpNull, [grpNull]]];

if (!local _convoy) exitWith {};

{
    unassignVehicle _x;
    moveOut _x;
} forEach (units _troops);

_troops leaveVehicle (assignedVehicle (leader _troops));
_troops setBehaviour "COMBAT";
_troops setCombatMode "RED";
_convoy setBehaviour "COMBAT";
_convoy setCombatMode "RED";
_convoy setSpeedMode "FULL";
