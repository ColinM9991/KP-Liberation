/*
    File: fn_civilian_releaseSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_populationReleased handler. Removes the civilians of a deactivated
        sector, later when the sector was captured, and lets its guerillas withdraw.

    Parameter(s):
        _sector - Deactivated sector [STRING, defaults to ""]
        _captured - Sector was captured by the players [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_captured", false, [false]]
];

private _steps = GVAR(populationSteps) deleteAt _sector;

if (!isNil "_steps") then {
    _steps resize 0;
};

private _units = GVAR(sectorUnits) deleteAt _sector;

if (!isNil "_units") then {
    [{
        {
            deleteVehicle _x;
        } forEach _this;
    }, _units, [0, POPULATION_CAPTURED_CLEANUP_DELAY] select _captured] call CBA_fnc_waitAndExecute;
};

private _groups = GVAR(sectorGuerilla) deleteAt _sector;

if (!isNil "_groups") then {
    [KPLIB_fnc_civilian_withdrawGuerilla, [_groups], GUERILLA_WITHDRAW_DELAY] call CBA_fnc_waitAndExecute;
};
