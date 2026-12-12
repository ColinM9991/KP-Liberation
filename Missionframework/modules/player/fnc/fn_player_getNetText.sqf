/*
    File: fn_player_getNetText.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the radio net of a squad channel as text for the loaded radio mod.

    Parameter(s):
        _channel - Channel of the squad [NUMBER, defaults to 0]

    Returns:
        Net description, "" without a channel or radio mod [STRING]
*/

#include "..\defines.hpp"


params [
    ["_channel", 0, [0]]
];

private _radio = GVAR(radioMod);

if (_channel <= 0 || {_radio isEqualTo RADIO_NONE}) exitWith {""};

if (_radio isEqualTo RADIO_TFAR) exitWith {
    format [localize "STR_COMMS_FREQUENCY", COMMS_BASE_FREQUENCY + _channel]
};

format [localize "STR_COMMS_CHANNEL", ((_channel - 1) % COMMS_ACRE_CHANNELS) + 1]
