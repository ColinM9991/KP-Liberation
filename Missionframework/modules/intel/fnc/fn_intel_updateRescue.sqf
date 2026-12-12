/*
    File: fn_intel_updateRescue.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Per frame handler of the search and rescue mission, run every few seconds. The mission
        ends once every pilot is either dead or at a FOB. Rescued pilots pay intel and leave the
        enemy side.

    Parameter(s):
        _arguments - The pilots [ARRAY]
        _handle - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["_arguments", "_handle"];
_arguments params ["_pilots"];

private _isMissing = {
    private _fob = [getPos _x] call KPLIB_fnc_fob_getNearest;

    alive _x && {_fob isEqualTo [] || {_x distance _fob > RESCUE_FOB_RANGE}}
};

if ((_pilots findIf _isMissing) > -1) exitWith {};

[_handle] call CBA_fnc_removePerFrameHandler;

[{
    private _rescued = _this select {alive _x};

    if (_rescued isEqualTo []) exitWith {
        ["lib_intel_sar_failed"] call KPLIB_fnc_intel_finishMission;
    };

    private _group = createGroup [KPLIB_side_player, true];

    _rescued joinSilent _group;
    [_group] call KPLIB_fnc_core_resetWaypoints;

    [{
        {
            deleteVehicle _x;
        } forEach _this;
    }, _rescued, PRISONER_CLEANUP_DELAY] call CBA_fnc_waitAndExecute;

    [RESCUE_INTEL_PER_PILOT * (count _rescued)] call KPLIB_fnc_intel_addIntel;
    ["lib_intel_sar_succeeded"] call KPLIB_fnc_intel_finishMission;
}, _pilots, RESCUE_END_DELAY] call CBA_fnc_waitAndExecute;
