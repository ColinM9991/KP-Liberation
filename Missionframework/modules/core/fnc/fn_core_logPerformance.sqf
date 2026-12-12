/*
    File: fn_core_logPerformance.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Logs the fps and the local group, unit and script counts of this machine to the server log.
        Other modules add their own entries through KPLIB_core_event_diagnosticsCollected [entries].

    Parameter(s):
        None

    Returns:
        Nothing
*/

private _entries = [
    [] call KPLIB_fnc_core_getMachineName,
    format ["FPS: %1", (round (diag_fps * 100)) / 100],
    format ["Local groups: %1", {local _x} count allGroups],
    format ["Local units: %1", {local _x} count allUnits]
];

["KPLIB_core_event_diagnosticsCollected", [_entries]] call CBA_fnc_localEvent;

diag_activeScripts params ["_spawned", "_execVM", "_exec", "_execFSM"];
_entries pushBack format ["Active Scripts: [spawn: %1, execVM: %2, exec: %3, execFSM: %4]", _spawned, _execVM, _exec, _execFSM];

private _text = _entries joinString " - ";

if (isServer) then {
    [_text, "STATS"] call KPLIB_fnc_core_log;
} else {
    ["KPLIB_core_event_logRequested", [_text, "STATS"]] call CBA_fnc_serverEvent;
};
