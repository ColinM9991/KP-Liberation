/*
    File: fn_core_log.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Writes a message to the RPT of the local machine with the KP Liberation prefix and a tag.

    Parameter(s):
        _text - Text to write to the log [STRING, defaults to ""]
        _tag - Tag shown between the prefix and the text [STRING, defaults to "INFO"]

    Returns:
        Nothing
*/

params [
    ["_text", "", [""]],
    ["_tag", "INFO", [""]]
];

if (_text isEqualTo "" || {_tag isEqualTo ""}) exitWith {
    diag_log text "[KPLIB] [ERROR] Empty log text or tag given";
};

diag_log text format ["[KPLIB] [%1] %2", _tag, _text];
