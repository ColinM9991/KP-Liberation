/*
    File: fn_core_logMissionInfo.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Logs the mission, world, version, presets and detected mods at mission start.

    Parameter(s):
        None

    Returns:
        Nothing
*/

{
    [_x, "MISSIONSTART"] call KPLIB_fnc_core_log;
} forEach [
    "------------------------------------",
    format ["Name: %1", localize "STR_MISSION_TITLE"],
    format ["World: %1", worldName],
    format ["Version: %1", localize "STR_MISSION_VERSION"],
    format ["Author: %1", [missionConfigFile] call BIS_fnc_overviewAuthor],
    format ["Preset player: %1", KPLIB_presetPlayer],
    format ["Preset enemy: %1", KPLIB_presetEnemy],
    format ["Preset resistance: %1", KPLIB_presetResistance],
    format ["Preset civilians: %1", KPLIB_presetCivilians],
    format ["Preset arsenal: %1", KPLIB_presetArsenal],
    format ["ACE: %1", KPLIB_ace],
    format ["KP Ranks: %1", isClass (configFile >> "CfgPatches" >> "KP_Ranks")],
    "------------------------------------"
];
