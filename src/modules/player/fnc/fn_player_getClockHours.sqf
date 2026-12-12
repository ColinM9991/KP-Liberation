/*
    File: fn_player_getClockHours.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the real world time as hours since 1970, to age persistence records across restarts.

    Parameter(s):
        None

    Returns:
        Hours since 1970-01-01 00:00 UTC [NUMBER]
*/

systemTimeUTC params ["_year", "_month", "_day", "_hour"];

private _shiftedYear = [_year, _year - 1] select (_month <= 2);
private _shiftedMonth = [_month - 3, _month + 9] select (_month <= 2);
private _era = floor (_shiftedYear / 400);
private _yearOfEra = _shiftedYear - _era * 400;
private _dayOfYear = floor ((153 * _shiftedMonth + 2) / 5) + _day - 1;
private _dayOfEra = _yearOfEra * 365 + floor (_yearOfEra / 4) - floor (_yearOfEra / 100) + _dayOfYear;

(_era * 146097 + _dayOfEra - 719468) * 24 + _hour
