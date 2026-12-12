/*
    File: fn_core_changeWeather.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Moves a new weather front in, picked by the weather setting and the season.

    Parameter(s):
        _transitionTime - Seconds the change takes [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_transitionTime", 0, [0]]
];

private _allowed = WEATHER_SETTING_FRONTS select (KPLIB_param_weather - 1);
private _fronts = WEATHER_FRONTS select {(_x select 0) in _allowed};
private _month = date select 1;
private _factors = createHashMap;

if (_month in WEATHER_SUMMER_MONTHS) then {
    _factors = createHashMapFromArray WEATHER_SUMMER_FACTORS;
};
if (_month in WEATHER_WINTER_MONTHS) then {
    _factors = createHashMapFromArray WEATHER_WINTER_FACTORS;
};

private _current = GVAR(weatherFront);
private _weights = _fronts apply {
    (_x select 5) * (_factors getOrDefault [_x select 0, 1]) * ([1, WEATHER_REPEAT_FACTOR] select ((_x select 0) isEqualTo _current))
};
private _roll = {
    params ["_min", "_max"];

    _min + random (_max - _min)
};

(_fronts selectRandomWeighted _weights) params ["_name", "_overcastRange", "_rainRange", "_windRange", "_hoursRange"];

private _overcast = _overcastRange call _roll;
private _rain = _rainRange call _roll;
private _wind = _windRange call _roll;

_transitionTime setOvercast _overcast;
_transitionTime setRain _rain;
_transitionTime setWindStr _wind;
_transitionTime setGusts (_wind * WEATHER_GUST_SHARE);
_transitionTime setWindDir (WEATHER_WIND_DIRECTION - WEATHER_WIND_SPREAD + random (2 * WEATHER_WIND_SPREAD));

SVAR(weatherFront, _name);
SVAR(weatherHoursLeft, _hoursRange call _roll);

[format ["%1 front moves in over %2 seconds: overcast %3, rain %4, wind %5", _name, _transitionTime, _overcast, _rain, _wind], "WEATHER"] call KPLIB_fnc_core_log;
