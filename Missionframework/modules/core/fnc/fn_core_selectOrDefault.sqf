/*
    File: fn_core_selectOrDefault.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Selects an array element by index and falls back to a default when the index is outside the
        array, as the result of find and findIf is when nothing matched.

    Parameter(s):
        _array - Array to select from [ARRAY, defaults to []]
        _index - Index of the element [NUMBER, defaults to -1]
        _default - Value returned when there is no such element [ANY, defaults to nil]

    Returns:
        Element or default [ANY]
*/

params [
    ["_array", [], [[]]],
    ["_index", -1, [0]],
    "_default"
];

if (_index < 0 || {_index >= count _array}) exitWith {_default};

_array select _index
