/*
    File: fn_build_requestFob.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Requests permission to place a FOB from a box or truck.

    Parameter(s):
        _source - FOB box or truck [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_source", objNull, [objNull]]
];

if (!hasInterface || {isNull _source} || {[] call KPLIB_fnc_build_isBuilding}) exitWith {};

["KPLIB_build_event_fobBuildRequested", [player, _source]] call CBA_fnc_serverEvent;
