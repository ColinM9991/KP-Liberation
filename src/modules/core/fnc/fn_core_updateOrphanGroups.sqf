/*
    File: fn_core_updateOrphanGroups.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Per frame handler on the server. Deletes groups left behind by a headless client once no player is near them.

    Parameter(s):
        _arguments - Not used [ARRAY]
        _handle - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["", "_handle"];

private _remaining = [];

{
    private _units = (units _x) select {alive _x};

    if (_units isEqualTo []) then {continue};

    if ((_units findIf {[_x, ORPHAN_PLAYER_RANGE] call KPLIB_fnc_core_isPlayerNear}) > -1) then {
        _remaining pushBack _x;
        continue;
    };

    private _vehicles = [];

    {
        private _vehicle = objectParent _x;

        if (!isNull _vehicle && {!(_vehicle getVariable ["KPLIB_captured", false])}) then {
            _vehicles pushBackUnique _vehicle;
        };

        deleteVehicle _x;
    } forEach _units;

    {
        if ((crew _x) isEqualTo []) then {
            deleteVehicle _x;
        };
    } forEach _vehicles;
} forEach (GVAR(orphanGroups) select {!isNull _x});

SVAR(orphanGroups, _remaining);

if (_remaining isEqualTo []) then {
    [_handle] call CBA_fnc_removePerFrameHandler;
    SVAR(orphanHandler, -1);
};
