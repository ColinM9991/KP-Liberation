/*
    File: fn_player_getHealthColor.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the colour that shows how healthy a unit is.

    Parameter(s):
        _health - Health between 0 and 1 [NUMBER, defaults to 1]

    Returns:
        Colour [ARRAY]
*/

params [
    ["_health", 1, [0]]
];

switch (true) do {
    case (_health < 0.2): {[1, 0, 0, 1]};
    case (_health < 0.4): {[1, 0.5, 0, 1]};
    case (_health < 0.6): {[1, 1, 0, 1]};
    default {[1, 1, 1, 1]};
}
