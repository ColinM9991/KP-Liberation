/*
    File: fn_core_loadConfig.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Loads the user editable config files from the mission root, applies the mission settings and loads the selected presets.
        Runs on every machine. Clients run it after the server has finished its init.

    Parameter(s):
        None

    Returns:
        Nothing
*/

{
    [] call compile preprocessFileLineNumbers _x;
} forEach [
    "KPLIB_config.sqf",
    "KPLIB_whitelists.sqf",
    "KPLIB_transportConfigs.sqf",
    "KPLIB_classnameLists.sqf"
];

[] call KPLIB_fnc_core_applySettings;
[] call KPLIB_fnc_core_loadPresets;

[] call compile preprocessFileLineNumbers "KPLIB_objectInits.sqf";
