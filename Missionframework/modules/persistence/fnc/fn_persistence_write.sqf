/*
    File: fn_persistence_write.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Writes save data to the mission profile of the server. The mission profile is a file of its own, shared by the missions with the
        same missionGroup in description.ext, so a save does not rewrite the player profile.

    Parameter(s):
        _data - Save data, key to data [HASHMAP, defaults to an empty hashmap]

    Returns:
        Save was written [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

private _entries = [];
{
    _entries pushBack [_x, _y];
} forEach _data;

missionProfileNamespace setVariable [KPLIB_save_key, str [SAVE_FORMAT_VERSION, KPLIB_version, _entries]];

private _isWritten = saveMissionProfileNamespace;

if (!_isWritten) then {
    ["The mission profile could not be written, the save is not on disk", "SAVE"] call KPLIB_fnc_core_log;
};

_isWritten
