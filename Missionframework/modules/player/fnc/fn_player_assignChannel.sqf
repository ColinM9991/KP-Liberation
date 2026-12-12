/*
    File: fn_player_assignChannel.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_player_event_channelRequested handler on the server. Gives a player group the lowest free radio channel.

    Parameter(s):
        _group - Group that asks for a channel [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_group", grpNull, [grpNull]]
];

if (isNull _group || {(_group getVariable [COMMS_GROUP_VARIABLE, 0]) > 0}) exitWith {};

private _used = (groups KPLIB_side_player) apply {_x getVariable [COMMS_GROUP_VARIABLE, 0]};
private _channel = selectMin (((_used apply {_x + 1}) + [1]) - _used);

_group setVariable [COMMS_GROUP_VARIABLE, _channel, true];
