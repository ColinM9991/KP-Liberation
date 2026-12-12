/*
    File: fn_core_changeWeather.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts a transition to a random overcast value allowed by the weather setting.

    Parameter(s):
        _transitionTime - Seconds the transition takes [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_transitionTime", 0, [0]]
];

private _overcast = selectRandom ([WEATHER_FIXED, WEATHER_MILD, WEATHER_FULL] select (KPLIB_param_weather - 1));

_transitionTime setOvercast _overcast;

[format ["Overcast changes to %1 over %2 seconds", _overcast, _transitionTime], "WEATHER"] call KPLIB_fnc_core_log;
