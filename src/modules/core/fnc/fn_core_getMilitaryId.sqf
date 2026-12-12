/*
    File: fn_core_getMilitaryId.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Converts a number to an ID from the military alphabet, such as "Alpha" for 0.

    Parameter(s):
        _number - Number to convert, starting at 0 [NUMBER, defaults to 0]

    Returns:
        Military ID [STRING]
*/

params [
    ["_number", 0, [0]]
];

private _remaining = _number + 1;
private _base = count KPLIB_militaryAlphabet;
private _digits = [];

while {_remaining > 0} do {
    _digits pushBack ((_remaining % _base) - 1);
    _remaining = floor (_remaining / _base);
};

reverse _digits;

(_digits apply {KPLIB_militaryAlphabet select _x}) joinString " "
