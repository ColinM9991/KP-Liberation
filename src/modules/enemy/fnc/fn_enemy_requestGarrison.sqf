/*
    File: fn_enemy_requestGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Asks the least loaded headless client to spawn the garrison of an activated sector.
        The server spawns the garrison itself when no headless client is connected.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

params [
    ["_marker", "", [""]]
];

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;
private _fortification = [_marker] call KPLIB_fnc_enemy_getFortification;
private _record = [_marker] call KPLIB_fnc_enemy_getGarrisonRecord;

if (isNull _headlessClient) exitWith {
    ["KPLIB_enemy_event_garrisonRequested", [_marker, _fortification, _record]] call CBA_fnc_localEvent;
};

["KPLIB_enemy_event_garrisonRequested", [_marker, _fortification, _record], _headlessClient] call CBA_fnc_targetEvent;
