/*
    File: fn_campaign_assignVehicleUnlocks.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Restores the saved links between unlockable vehicles and military sectors and links the
        vehicles and sectors that are still free at random.

    Parameter(s):
        _saved - Saved [vehicle classname, sector marker] pairs [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_saved", [], [[]]]
];

private _unlocks = _saved select {
    (_x select 0) in KPLIB_b_vehToUnlock && {(KPLIB_sectors_types getOrDefault [_x select 1, ""]) isEqualTo "military"}
};

private _freeVehicles = KPLIB_b_vehToUnlock - (_unlocks apply {_x select 0});
private _freeSectors = KPLIB_sectors_military - (_unlocks apply {_x select 1});
private _newUnlocks = (count _freeVehicles) min (count _freeSectors);

for "_i" from 1 to _newUnlocks do {
    _unlocks pushBack [
        _freeVehicles deleteAt (floor random count _freeVehicles),
        _freeSectors deleteAt (floor random count _freeSectors)
    ];
};

if (_newUnlocks > 0) then {
    [format ["Assigned %1 unlockable vehicles to military sectors", _newUnlocks], "CAMPAIGN"] call KPLIB_fnc_core_log;
};

PSVAR(vehicleUnlocks, _unlocks);
