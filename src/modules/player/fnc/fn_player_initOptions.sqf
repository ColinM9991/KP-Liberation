/*
    File: fn_player_initOptions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Loads the player options, adds the action that opens the options dialog and applies the options.
        The options follow the player into and out of vehicles.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _options = [] call KPLIB_fnc_player_loadOptions;
SVAR(options, _options);

[[
    format ["<t color='#FF8000'>%1</t>", localize "STR_KPPLM_ACTIONOPEN"],
    {
        [] call KPLIB_fnc_player_openOptions;
    },
    nil,
    OPTIONS_ACTION_PRIORITY,
    false,
    true,
    "",
    "_target isEqualTo _originalTarget"
]] call CBA_fnc_addPlayerAction;

["vehicle", {
    [] call KPLIB_fnc_player_handleVehicleChange;
}] call CBA_fnc_addPlayerEventHandler;

[] call KPLIB_fnc_player_applyOptions;
