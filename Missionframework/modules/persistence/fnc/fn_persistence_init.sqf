/*
    File: fn_persistence_init.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts persistence on the server: applies the save wipe parameter, loads the save, saves when the last player leaves
        and saves every KPLIB_save_interval seconds until the campaign ends, when the save is wiped.
        Modules with saved state must register their KPLIB_persistence_event_load and KPLIB_persistence_event_save handlers before this runs.

    Parameter(s):
        None

    Returns:
        Nothing
*/

if (!isServer) exitWith {};

if (KPLIB_param_wipeSave) then {
    [] call KPLIB_fnc_persistence_wipe;
    ["Save wiped via mission parameters", "SAVE"] call KPLIB_fnc_core_log;
};

if (hasInterface) then {
    [{!isNull findDisplay 46}, {
        (findDisplay 46) displayAddEventHandler ["Unload", {
            ["Player server exit. Saving mission data.", "SAVE"] call KPLIB_fnc_core_log;
            [] call KPLIB_fnc_persistence_save;
        }];
    }] call CBA_fnc_waitUntilAndExecute;
} else {
    addMissionEventHandler ["HandleDisconnect", {
        params ["_unit"];

        if (allPlayers isNotEqualTo []) exitWith {false};

        deleteVehicle _unit;
        ["Last player disconnected. Saving mission data.", "SAVE"] call KPLIB_fnc_core_log;
        [] call KPLIB_fnc_persistence_save;
        false
    }];
};

[] call KPLIB_fnc_persistence_load;

[{
    if (KPLIB_endgame == 1) exitWith {
        [_this select 1] call CBA_fnc_removePerFrameHandler;
        [] call KPLIB_fnc_persistence_wipe;
        ["Campaign ended. Save wiped.", "SAVE"] call KPLIB_fnc_core_log;
    };

    private _start = diag_tickTime;
    [] call KPLIB_fnc_persistence_save;

    if (KPLIB_savegame_debug) then {
        [format ["Campaign saved - Time needed: %1 seconds", diag_tickTime - _start], "SAVE"] call KPLIB_fnc_core_log;
    };
}, KPLIB_save_interval] call CBA_fnc_addPerFrameHandler;
