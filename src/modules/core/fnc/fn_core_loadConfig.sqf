/*
    File: fn_core_loadConfig.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Loads the config files from the mission root, applies the mission settings and loads the selected presets.

    Parameter(s):
        None

    Returns:
        Nothing
*/

{
    [] call compileScript [_x];
} forEach [
    "KPLIB_config.sqf",
    "KPLIB_whitelists.sqf",
    "KPLIB_transportConfigs.sqf",
    "KPLIB_classnameLists.sqf"
];

[] call KPLIB_fnc_core_applySettings;
[] call KPLIB_fnc_core_loadPresets;
["KPLIB_core_event_configLoaded", []] call CBA_fnc_localEvent;

[] call compileScript ["KPLIB_objectInits.sqf"];
[] call KPLIB_fnc_core_registerObjectInits;
