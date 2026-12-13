/*
    File: fn_core_addMissionEventHandler.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-13
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds a handler for an engine mission event. Each event gets a single engine handler on this machine that passes it on to every module handler.

    Parameter(s):
        _event - Mission event name, such as "EntityKilled" [STRING, defaults to ""]
        _code - Handler, gets the event parameters in _this [CODE, defaults to {}]

    Returns:
        CBA event handler ID [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_event", "", [""]],
    ["_code", {}, [{}]]
];

private _registered = GVAR(missionEvents);

if !(_event in _registered) then {
    _registered set [_event, addMissionEventHandler [_event, {
        ["KPLIB_core_event_mission" + _thisEvent, _this] call CBA_fnc_localEvent;
        false
    }]];
};

["KPLIB_core_event_mission" + _event, _code] call CBA_fnc_addEventHandler
