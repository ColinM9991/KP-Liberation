/*
    File: fn_core_isFlyingWeather.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns whether the weather lets aircraft fly.

    Parameter(s):
        None

    Returns:
        Aircraft can fly [BOOL]
*/

#include "..\defines.hpp"

fog < WEATHER_FLY_MAX_FOG && {rain < WEATHER_FLY_MAX_RAIN} && {windStr < WEATHER_FLY_MAX_WIND}
