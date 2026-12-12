/*
    File: fn_persistence_load.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reads the save from the mission profile of the server and raises KPLIB_persistence_event_load with a key to data hashmap, which is empty when there is no save.
        When the mission profile holds no save, the save is moved over from the player profile, where 0.96.8 and earlier kept it: it is written to the
        mission profile and then deleted from the player profile, which is not used again.
        Saves from 0.96.8 and earlier are converted with KPLIB_fnc_persistence_migrateLegacySave.
        Sets KPLIB_saveLoaded and raises KPLIB_persistence_event_loaded once every module has restored its state.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _start = diag_tickTime;
private _saveData = missionProfileNamespace getVariable [KPLIB_save_key, []];
private _isImported = _saveData isEqualTo [];
private _data = createHashMap;

if (_isImported) then {
    _saveData = profileNamespace getVariable [KPLIB_save_key, []];
};

KPLIB_saveLoaded = false;

if (_saveData isEqualType "") then {
    _saveData = parseSimpleArray _saveData;
};

switch (true) do {
    case (_saveData isEqualTo []): {
        ["No save data found", "SAVE"] call KPLIB_fnc_core_log;
    };
    case ((_saveData select 0) isEqualType 0): {
        _saveData params ["_format", "_version", "_entries"];
        [format ["Save data format %1 from version %2", _format, _version joinString "."], "SAVE"] call KPLIB_fnc_core_log;
        _data = createHashMapFromArray _entries;
    };
    default {
        _data = [_saveData] call KPLIB_fnc_persistence_migrateLegacySave;
    };
};

if (_isImported && {_saveData isNotEqualTo []} && {[_data] call KPLIB_fnc_persistence_write}) then {
    profileNamespace setVariable [KPLIB_save_key, nil];
    saveProfileNamespace;
    ["Save data moved from the player profile to the mission profile", "SAVE"] call KPLIB_fnc_core_log;
};

{
    _x setVariable ["KPLIB_edenObject", true];
} forEach (allMissionObjects "");

if ("dateTime" in _data) then {
    setDate (_data get "dateTime");
};

["KPLIB_persistence_event_load", [_data]] call CBA_fnc_localEvent;

KPLIB_saveLoaded = true;
publicVariable "KPLIB_saveLoaded";

["KPLIB_persistence_event_loaded", []] call CBA_fnc_localEvent;

[format ["Save data loaded - Time needed: %1 seconds", diag_tickTime - _start], "SAVE"] call KPLIB_fnc_core_log;
