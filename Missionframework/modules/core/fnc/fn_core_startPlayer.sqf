/*
    File: fn_core_startPlayer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Finishes the start on a machine with a player once the player unit is alive. Creates the shared
        selection marker, raises KPLIB_core_event_playerReady [player] once and
        KPLIB_core_event_playerSpawned [new unit, old unit] now and on every respawn.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[
    ["UpdateDetails", [localize "STR_MISSION_VERSION", "on", getText (configFile >> "CfgWorlds" >> worldName >> "description")] joinString " "]
] call (missionNamespace getVariable ["DiscordRichPresence_fnc_update", {}]);

private _marker = createMarkerLocal [SELECTION_MARKER, markers_reset];
_marker setMarkerColorLocal "ColorGreen";
_marker setMarkerTypeLocal "Select";

["KPLIB_core_event_playerReady", [player]] call CBA_fnc_localEvent;
["KPLIB_core_event_playerSpawned", [player, objNull]] call CBA_fnc_localEvent;

player addEventHandler ["Respawn", {
    ["KPLIB_core_event_playerSpawned", _this] call CBA_fnc_localEvent;
}];

[] call KPLIB_fnc_core_initRevive;

if (!isServer) then {
    [KPLIB_fnc_core_logPerformance, DIAGNOSTICS_INTERVAL_CLIENT] call CBA_fnc_addPerFrameHandler;
};

KPLIB_init = true;
