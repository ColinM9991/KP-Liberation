/*
    File: fn_civilian_showMessage.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_message handler on clients. Shows a reputation message in the chat.

    Parameter(s):
        _key - Stringtable key of the message [STRING, defaults to ""]
        _arguments - Values for the placeholders of the message [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_key", "", [""]],
    ["_arguments", [], [[]]]
];

systemChat (format ([localize _key] + _arguments));
