/*
    File: fn_resources_refresh.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recalculates the FOB resources and the unit and aircraft counts right away.

    Parameter(s):
        _position - Changed FOB position [ARRAY, defaults to [] for all FOBs]

    Returns:
        Nothing
*/

params [
    ["_position", [], [[]]]
];

if !(missionNamespace getVariable ["KPLIB_saveLoaded", false]) exitWith {};

if (_position isEqualTo []) then {
    [[], true] call KPLIB_fnc_resources_update;
} else {
    [[_position]] call KPLIB_fnc_resources_update;
};

[] call KPLIB_fnc_resources_updateCounts;
