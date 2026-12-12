/*
    File: fn_player_getCommsText.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the comms card that lists the player squads, their leaders and their radio nets.

    Parameter(s):
        None

    Returns:
        Structured text of the comms card [STRING]
*/

#include "..\defines.hpp"

private _radio = GVAR(radioMod);
private _own = group player;
private _groups = (groups KPLIB_side_player) select {isPlayer leader _x};
private _order = [];

{
    _order pushBack [_x getVariable [COMMS_GROUP_VARIABLE, 0], _forEachIndex];
} forEach _groups;

_order sort true;

private _sorted = _order apply {_groups select (_x select 1)};
private _lines = [localize "STR_COMMS_INTRO"];

if (_radio isEqualTo RADIO_NONE) then {
    _lines pushBack (localize "STR_COMMS_VANILLA");
};

if (_radio isEqualTo RADIO_TFAR) then {
    _lines pushBack (format [localize "STR_COMMS_COMMAND_NET", format [localize "STR_COMMS_FREQUENCY", COMMS_COMMAND_FREQUENCY]]);
};

_lines pushBack "";

{
    private _channel = _x getVariable [COMMS_GROUP_VARIABLE, 0];
    private _players = {isPlayer _x} count units _x;
    private _net = [_channel] call KPLIB_fnc_player_getNetText;
    private _line = format [localize "STR_COMMS_LINE", groupId _x, name leader _x, _players];

    if (_net isNotEqualTo "") then {
        _line = format ["%1 - %2", _line, _net];
    };

    if (_x isEqualTo _own) then {
        _line = format ["<font color='%1'>%2</font>", COMMS_OWN_COLOR, _line];
    };

    _lines pushBack _line;
} forEach _sorted;

if (_radio isNotEqualTo RADIO_NONE) then {
    _lines pushBack "";
    _lines pushBack (format ["<execute expression='[] call KPLIB_fnc_player_applyRadioPlan;'>%1</execute>", localize "STR_COMMS_APPLY"]);
};

_lines joinString "<br/>"
