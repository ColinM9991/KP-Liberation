/*
    File: fn_campaign_getStats.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets every campaign statistic on the server. The playtime includes the running session.

    Parameter(s):
        None

    Returns:
        Statistics as [name, value] pairs [ARRAY]
*/

#include "..\defines.hpp"

private _stats = GVAR(stats);
private _sessionTime = round (CBA_missionTime - GVAR(playtimeStart));

STAT_NAMES apply {
    private _value = _stats getOrDefault [_x, 0];

    if (_x isEqualTo STAT_PLAYTIME) then {
        _value = _value + _sessionTime;
    };

    [_x, _value]
}
