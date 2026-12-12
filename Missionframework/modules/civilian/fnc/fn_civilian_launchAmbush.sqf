/*
    File: fn_civilian_launchAmbush.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets a hidden guerilla group leave its buildings and attack through the town.

    Parameter(s):
        _group - Guerilla group [GROUP, defaults to grpNull]
        _sector - Ambushed sector [STRING, defaults to ""]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]],
    ["_sector", "", [""]]
];

private _center = markerPos _sector;

{
    _x setUnitPos "AUTO";
} forEach (units _group);

(units _group) doFollow (leader _group);
_group setBehaviour "COMBAT";
_group setCombatMode "RED";

[_group, _center, 20, ["SAD"], ["FULL"]] call KPLIB_fnc_core_addWaypoints;
[_group, _center, 150, ["SAD", "SAD", "SAD"]] call KPLIB_fnc_core_addWaypoints;
