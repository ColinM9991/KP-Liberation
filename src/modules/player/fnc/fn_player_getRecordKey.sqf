/*
    File: fn_player_getRecordKey.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the key the persistence record of a player is kept under.

    Parameter(s):
        _uid - Steam id of the player [STRING, defaults to ""]
        _side - Side the player plays on [SIDE, defaults to sideUnknown]

    Returns:
        Key of the record [STRING]
*/

params [
    ["_uid", "", [""]],
    ["_side", sideUnknown, [sideUnknown]]
];

format ["%1_%2", _uid, _side]
