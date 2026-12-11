/*
    File: fn_logistics_getTravelTime.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Works out how many convoy updates the trip between the two ends of a convoy route takes.

    Parameter(s):
        _convoy - Convoy entry [ARRAY, defaults to []]

    Returns:
        Updates needed for the trip [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]]
];

ceil (((_convoy select CONVOY_POSITION_A) distance2D (_convoy select CONVOY_POSITION_B)) / CONVOY_DISTANCE_PER_TICK)
