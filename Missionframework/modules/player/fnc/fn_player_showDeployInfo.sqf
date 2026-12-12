/*
    File: fn_player_showDeployInfo.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the player name, the place they deployed to, the date and the nearest sector.

    Parameter(s):
        _place - Name of the place the player deployed to [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_place", "", [""]]
];

date params ["_year", "_month", "_day", "_hour", "_minute"];

private _sector = [DEPLOY_INFO_SECTOR_RADIUS] call KPLIB_fnc_campaign_getNearestSector;

if (_sector != "") then {
    _sector = format ["%1 %2", localize "STR_SPAWN_NEAR", markerText _sector];
};

[
    format [
        "<t size='0.7' align='left'>%1<br/>%2<br/>%3/%4/%5 %6:%7<br/>%8</t>",
        name player,
        _place,
        _day,
        _month,
        _year,
        [_hour, 2] call CBA_fnc_formatNumber,
        [_minute, 2] call CBA_fnc_formatNumber,
        _sector
    ],
    1,
    0.8,
    8,
    1
] spawn BIS_fnc_dynamicText;
