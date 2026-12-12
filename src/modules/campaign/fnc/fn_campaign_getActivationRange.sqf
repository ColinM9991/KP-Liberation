/*
    File: fn_campaign_getActivationRange.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the range at which sectors activate. The range shrinks down to three quarters as the
        number of enemy units approaches the enemy unit cap.

    Parameter(s):
        _unitCount - Number of enemy units to take into account [NUMBER, defaults to 0]

    Returns:
        Activation range [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_unitCount", 0, [0]]
];

if (_unitCount < KPLIB_cap_enemySide / 2) exitWith {KPLIB_range_sectorActivation};
if (_unitCount > KPLIB_cap_enemySide) exitWith {KPLIB_range_sectorActivation * ACTIVATION_RANGE_MIN_FACTOR};

KPLIB_range_sectorActivation * (1 - 0.5 * ((_unitCount / KPLIB_cap_enemySide) - 0.5))
