/*
    File: fn_core_startEnvironment.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the time multiplier, the optional fog removal and the weather fronts on the server.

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

SVAR(weatherDayTime, dayTime);

[0] call KPLIB_fnc_core_changeWeather;
forceWeatherChange;
[KPLIB_fnc_core_updateWeather, WEATHER_UPDATE_INTERVAL] call CBA_fnc_addPerFrameHandler;
