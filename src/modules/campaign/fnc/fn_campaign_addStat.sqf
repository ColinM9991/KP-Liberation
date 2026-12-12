/*
    File: fn_campaign_addStat.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds to a campaign statistic on the server. The statistics are saved and shown on the end screen.

    Parameter(s):
        _name      - Name of the statistic, such as "stats_fobs_built" [STRING, defaults to ""]
        _amount    - Amount to add [NUMBER, defaults to 1]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_name", "", [""]],
    ["_amount", 1, [0]]
];

if (!isServer) exitWith {};

private _stats = GVAR(stats);
_stats set [_name, (_stats getOrDefault [_name, 0]) + _amount];
