/*
    File: fn_persistence_init.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts persistence on the server: loads the save and saves periodically and when the last player leaves.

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
    ["HandleDisconnect", {
        params ["_unit"];

        if ((allPlayers - (entities "HeadlessClient_F") - [_unit]) isNotEqualTo []) exitWith {};

        deleteVehicle _unit;
        ["Last player disconnected. Saving mission data.", "SAVE"] call KPLIB_fnc_core_log;
        [] call KPLIB_fnc_persistence_save;
    }] call KPLIB_fnc_core_addMissionEventHandler;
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
