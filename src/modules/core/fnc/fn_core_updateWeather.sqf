/*
    File: fn_core_updateWeather.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Brings in the next weather front when the current one has passed and rolls for morning fog.

    Parameter(s):
        _arguments - Unused [ARRAY, defaults to []]
        _handle - Per frame handler id [NUMBER, defaults to -1]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_arguments", [], [[]]],
    ["_handle", -1, [0]]
];

if (KPLIB_endgame isNotEqualTo 0) exitWith {
    [_handle] call CBA_fnc_removePerFrameHandler;
};

private _hoursLeft = GVAR(weatherHoursLeft) - ((dayTime - GVAR(weatherDayTime) + 24) mod 24);

SVAR(weatherDayTime, dayTime);
SVAR(weatherHoursLeft, _hoursLeft);

if (_hoursLeft <= 0) then {
    [WEATHER_TRANSITION_TIME * timeMultiplier] call KPLIB_fnc_core_changeWeather;
};

if (!KPLIB_param_vanillaFog) exitWith {};

private _today = [date select 1, date select 2];

if (
    dayTime >= WEATHER_FOG_START
    && {dayTime < WEATHER_FOG_END}
    && {GVAR(fogDay) isNotEqualTo _today}
) then {
    SVAR(fogDay, _today);

    private _current = GVAR(weatherFront);
    private _front = [WEATHER_FRONTS, WEATHER_FRONTS findIf {(_x select 0) isEqualTo _current}, []] call KPLIB_fnc_core_selectOrDefault;

    if ((random 1) < (_front param [6, 0])) then {
        (WEATHER_FOG_TRANSITION * timeMultiplier) setFog [WEATHER_FOG_MIN + random WEATHER_FOG_SPREAD, WEATHER_FOG_DECAY, 0];
        SVAR(foggy, true);
        ["Morning fog rolls in", "WEATHER"] call KPLIB_fnc_core_log;
    };
};

if (GVAR(foggy) && {dayTime >= WEATHER_FOG_CLEAR}) then {
    (WEATHER_FOG_TRANSITION * timeMultiplier) setFog [0, 0, 0];
    SVAR(foggy, false);
};
