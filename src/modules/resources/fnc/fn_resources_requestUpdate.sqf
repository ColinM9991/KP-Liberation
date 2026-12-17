/*
    File: fn_resources_requestUpdate.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Recalculates the FOB resources shortly after something changed, once for a burst of changes.

    Parameter(s):
        _position - Changed location or empty for a cap change [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [], [[]]]
];

if (!isServer || {!(missionNamespace getVariable ["KPLIB_saveLoaded", false])}) exitWith {};

if (_position isNotEqualTo []) then {
    GVAR(updatePositions) pushBackUnique _position;
};

if (GVAR(updatePending)) exitWith {};

SVAR(updatePending, true);

[{
    private _positions = GVAR(updatePositions);

    SVAR(updatePositions, []);
    SVAR(updatePending, false);

    [_positions] call KPLIB_fnc_resources_update;
}, [], UPDATE_REQUEST_DELAY] call CBA_fnc_waitAndExecute;
