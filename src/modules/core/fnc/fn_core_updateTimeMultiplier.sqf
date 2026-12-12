/*
    File: fn_core_updateTimeMultiplier.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Applies the day duration setting, four times faster at night when shorter nights are enabled.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _isNight = dayTime > NIGHT_START || {dayTime < NIGHT_END};

setTimeMultiplier ([KPLIB_param_timeMulti, KPLIB_param_timeMulti * NIGHT_TIME_FACTOR] select (KPLIB_param_shorterNights && {_isNight}));
