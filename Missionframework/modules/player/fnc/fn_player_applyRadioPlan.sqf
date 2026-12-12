/*
    File: fn_player_applyRadioPlan.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets the radio of the player to the net of their squad when TFAR or ACRE is loaded.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _channel = (group player) getVariable [COMMS_GROUP_VARIABLE, 0];
private _radio = GVAR(radioMod);

if (_channel <= 0 || {_radio isEqualTo RADIO_NONE}) exitWith {
    [localize "STR_COMMS_NO_PLAN"] call CBA_fnc_notify;
};

private _isSet = false;

if (_radio isEqualTo RADIO_TFAR) then {
    if (call TFAR_fnc_haveSWRadio) then {
        [call TFAR_fnc_activeSwRadio, str (COMMS_BASE_FREQUENCY + _channel)] call TFAR_fnc_setSwFrequency;
        _isSet = true;
    };

    if (call TFAR_fnc_haveLRRadio) then {
        [call TFAR_fnc_activeLrRadio, str COMMS_COMMAND_FREQUENCY] call TFAR_fnc_setLrFrequency;
    };
} else {
    _isSet = [((_channel - 1) % COMMS_ACRE_CHANNELS) + 1] call acre_api_fnc_setCurrentRadioChannelNumber;
};

[localize (["STR_COMMS_NO_RADIO", "STR_COMMS_APPLIED"] select _isSet)] call CBA_fnc_notify;
