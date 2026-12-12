/*
    File: fn_campaign_getActivationDelay.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets how long a sector waits before it spawns its garrison.
        The fewer player side units are near, the longer the sector waits for the rest of them.

    Parameter(s):
        _bluforNear - Player side units inside the activation range [NUMBER, defaults to 0]

    Returns:
        Delay in seconds [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_bluforNear", 0, [0]]
];

if (_bluforNear <= 0) exitWith {0};

ACTIVATION_STEP_DELAY * ({_bluforNear <= _x} count ACTIVATION_THRESHOLDS)
