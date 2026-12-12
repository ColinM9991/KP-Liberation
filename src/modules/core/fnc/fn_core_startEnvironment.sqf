/*
    File: fn_core_startEnvironment.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the time multiplier, the optional fog removal and the weather changes on the server.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

[] call KPLIB_fnc_core_updateTimeMultiplier;
[KPLIB_fnc_core_updateTimeMultiplier, TIME_INTERVAL] call CBA_fnc_addPerFrameHandler;

if (!KPLIB_param_vanillaFog) then {
    FOG_CHANGE_TIME setFog [0, 0, 0];
    [{FOG_CHANGE_TIME setFog [0, 0, 0];}, FOG_INTERVAL] call CBA_fnc_addPerFrameHandler;
};

[0] call KPLIB_fnc_core_changeWeather;
forceWeatherChange;
[WEATHER_TRANSITION_TIME * timeMultiplier] call KPLIB_fnc_core_changeWeather;

[{
    params ["", "_handle"];

    if (KPLIB_endgame isNotEqualTo 0) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
    };

    [WEATHER_TRANSITION_TIME * timeMultiplier] call KPLIB_fnc_core_changeWeather;
}, WEATHER_INTERVAL] call CBA_fnc_addPerFrameHandler;
