/*
    File: fn_core_indexList.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets a map from the keys of a list of entries to their indexes, rebuilt only when the list was replaced.

    Parameter(s):
        _name - Name the map is cached under [STRING, defaults to ""]
        _list - Entries as arrays [ARRAY, defaults to []]
        _column - Index of the key in an entry [NUMBER, defaults to 0]

    Returns:
        Key to index in the list [HASHMAP]
*/

#include "..\defines.hpp"

params [
    ["_name", "", [""]],
    ["_list", [], [[]]],
    ["_column", 0, [0]]
];

(GVAR(listIndexes) getOrDefault [_name, [[], createHashMap]]) params ["_indexed", "_index"];

if (_indexed isEqualRef _list) exitWith {_index};

_index = createHashMap;

{
    _index set [_x select _column, _forEachIndex];
} forEach _list;

GVAR(listIndexes) set [_name, [_list, _index]];

_index
