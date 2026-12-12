/*
    File: fn_fob_confirmClearance.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Asks the player to confirm a terrain clearance around a FOB and requests it from the server.

    Parameter(s):
        _position  - Position of the FOB [POSITION, defaults to [0, 0, 0]]
        _radius    - Radius of the clearance [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_radius", 0, [0]]
];

[_position, _radius] spawn {
    params ["_position", "_radius"];

    private _text = format [
        localize "STR_CONFIRM_CLEARANCE_TEXT",
        count ([_position, _radius] call KPLIB_fnc_core_getClearableObjects),
        floor _radius,
        [_position] call KPLIB_fnc_fob_getLocationName
    ];

    private _confirmed = [
        _text, localize "STR_CONFIRM_CLEARANCE_TITLE", localize "STR_CONFIRM", localize "STR_RECYCLING_CANCEL", nil, false, false
    ] call BIS_fnc_guiMessage;

    if (_confirmed) then {
        ["KPLIB_fob_event_clearanceRequested", [_position, _radius]] call CBA_fnc_serverEvent;
    };
};
