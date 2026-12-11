/*
    File: fn_logistics_resetConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Puts a convoy back on standby without a route or cargo.

    Parameter(s):
        _convoy - Convoy entry, changed in place [ARRAY, defaults to []]
        _keepTrucks - Convoy keeps its trucks [BOOL, defaults to true]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_convoy", [], [[]]],
    ["_keepTrucks", true, [false]]
];

if (!_keepTrucks) then {
    _convoy set [CONVOY_TRUCKS, 0];
};

_convoy set [CONVOY_POSITION_A, CONVOY_NO_POSITION];
_convoy set [CONVOY_POSITION_B, CONVOY_NO_POSITION];
_convoy set [CONVOY_CARGO_A, CONVOY_NO_RESOURCES];
_convoy set [CONVOY_CARGO_B, CONVOY_NO_RESOURCES];
_convoy set [CONVOY_LOADED, CONVOY_NO_RESOURCES];
_convoy set [CONVOY_STATUS, STATUS_STANDBY];
_convoy set [CONVOY_TIME, CONVOY_NO_TIME];
_convoy set [CONVOY_FLAG, FLAG_UNLOAD];
