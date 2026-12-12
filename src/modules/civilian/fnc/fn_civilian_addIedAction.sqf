/*
    File: fn_civilian_addIedAction.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_playerSpawned handler on clients. Adds the action to search suspicious objects for IEDs.

    Parameter(s):
        _player - Player unit [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_player", objNull, [objNull]]
];

[
    _player,
    "searchIed",
    localize "STR_IED_SEARCH",
    {
        ["KPLIB_civilian_event_iedSearchRequested", [[] call KPLIB_fnc_civilian_getIedProp, player]] call CBA_fnc_serverEvent;
    },
    "!isNull ([] call KPLIB_fnc_civilian_getIedProp)",
    -847,
    "#FFFF00",
    "",
    [],
    false,
    true
] call KPLIB_fnc_core_addPlayerAction;
