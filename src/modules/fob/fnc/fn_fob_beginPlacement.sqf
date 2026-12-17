/*
    File: fn_fob_beginPlacement.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reserves FOB placement for one player and their deployment box or truck.

    Parameter(s):
        _player - Requesting player [OBJECT, defaults to objNull]
        _source - FOB box or truck [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]],
    ["_source", objNull, [objNull]]
];

if (!isServer || {GVAR(placement) isNotEqualTo []}) exitWith {};
if (!isPlayer _player || {!alive _player} || {!isNull objectParent _player}) exitWith {};

if (
    !alive _source
    || {!(typeOf _source in [KPLIB_b_fobBox, KPLIB_b_fobTruck])}
    || {_player distance2D startbase <= FOB_STARTBASE_DISTANCE}
    || {surfaceIsWater getPos _player}
) exitWith {};

private _error = [getPosATL _player] call KPLIB_fnc_fob_checkPlacement;

if (_error isNotEqualTo []) exitWith {
    ["KPLIB_core_event_hintRequested", _error, _player] call CBA_fnc_targetEvent;
};

private _id = GVAR(placementId) + 1;
private _placement = [_player, _source, _id];

SVAR(placementId, _id);
SVAR(placement, _placement);
PSVAR(placementActive, true);

["KPLIB_fob_event_placementGranted", _placement, _player] call CBA_fnc_targetEvent;
