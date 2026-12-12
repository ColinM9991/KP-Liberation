/*
    File: fn_civilian_updateConvoyAmbush.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Per frame handler of a convoy ambush. Decides whether the guerillas escape with the cargo.

    Parameter(s):
        _arguments - Guerilla group, crates, position and seconds left [ARRAY]
        _handle - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["_arguments", "_handle"];
_arguments params ["_group", "_crates", "_position", "_remaining"];

private _guerillas = (units _group) select {alive _x};

if (_guerillas isNotEqualTo [] && {_remaining > 0}) exitWith {
    if (([_position, CONVOY_AMBUSH_PLAYER_RANGE] call KPLIB_fnc_core_getNearbyPlayers) isEqualTo []) then {
        _arguments set [3, _remaining - 1];
    };
};

[_handle] call CBA_fnc_removePerFrameHandler;

deleteMarker CONVOY_AMBUSH_MARKER;

["KPLIB_civilian_event_convoyAmbushEnded", []] call CBA_fnc_localEvent;

if (_guerillas isEqualTo []) exitWith {
    ["KPLIB_core_event_notificationRequested", ["lib_asymm_convoy_ambush_success", []]] call CBA_fnc_globalEvent;
};

["KPLIB_core_event_notificationRequested", ["lib_asymm_convoy_ambush_fail", []]] call CBA_fnc_globalEvent;

private _gain = GUERILLA_SURVIVOR_STRENGTH * (count _guerillas);

{
    deleteVehicle _x;
} forEach _guerillas;

{
    _gain = _gain + ([CONVOY_AMBUSH_CRATE_STRENGTH, CONVOY_AMBUSH_AMMO_STRENGTH] select ((typeOf _x) == KPLIB_b_crateAmmo));
    deleteVehicle _x;
} forEach _crates;

[_gain] call KPLIB_fnc_civilian_addGuerillaStrength;
