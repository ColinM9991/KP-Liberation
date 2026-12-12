/*
    File: fn_player_updateComms.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Requests a radio channel for the squad the player leads and keeps the comms card in the diary current.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _group = group player;

if (leader _group isEqualTo player && {(_group getVariable [COMMS_GROUP_VARIABLE, 0]) isEqualTo 0}) then {
    ["KPLIB_player_event_channelRequested", [_group]] call CBA_fnc_serverEvent;
};

private _text = [] call KPLIB_fnc_player_getCommsText;

if (_text isEqualTo GVAR(commsText)) exitWith {};

SVAR(commsText, _text);
[COMMS_RECORD, localize "STR_COMMS_TITLE", _text] call KPLIB_fnc_core_setDiaryRecord;
