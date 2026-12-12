/*
    File: fn_intel_offerTask.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Puts a secondary mission on the task board for free for a while.

    Parameter(s):
        _name - Name of the mission [STRING, defaults to ""]
        _duration - Seconds the offer stands [NUMBER, defaults to 1200]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_name", MISSION_NONE, [""]],
    ["_duration", OFFER_DURATION, [0]]
];

if (!(_name in GVAR(tasks)) || {_name in PGVAR(running, [])}) exitWith {};

private _offers = PGVAR(offers, createHashMap);

_offers set [_name, CBA_missionTime + _duration];
PSVAR(offers, _offers);

["KPLIB_intel_event_warningIssued", ["STR_SECONDARY_OFFERED", [localize ((GVAR(tasks) get _name) get "title")]]] call CBA_fnc_globalEvent;
