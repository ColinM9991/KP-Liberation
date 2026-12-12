/*
    File: fn_player_openHalo.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the HALO jump dialog, unless the jump is still on cooldown. A click on the map picks the
        drop point.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _cooldown = GVAR(lastHaloJump) + KPLIB_param_halo * 60 - time;

if (KPLIB_param_halo > 1 && {_cooldown >= 0}) exitWith {
    hint format [localize "STR_HALO_DENIED_COOLDOWN", ceil (_cooldown / 60)];
};

createDialog "liberation_halo";

private _mapHandler = addMissionEventHandler ["MapSingleClick", {
    params ["", "_position"];

    private _display = findDisplay HALO_IDD;
    private _town = (nearestLocations [_position, DEPLOY_TOWN_TYPES, DEPLOY_TOWN_RADIUS]) param [0, locationNull];

    SVAR(haloPosition, _position);
    "spawn_marker" setMarkerPosLocal _position;

    (_display displayCtrl HALO_IDC_JUMP) ctrlEnable true;

    if (!isNull _town) then {
        (_display displayCtrl HALO_IDC_HINT) ctrlSetText format [
            localize "STR_HALO_HINT_TOWN",
            ((_position distance2D locationPosition _town) / 1000) toFixed 1,
            text _town
        ];
    };
}];

SVAR(haloPosition, []);
SVAR(haloMapHandler, _mapHandler);

"spawn_marker" setMarkerTextLocal localize "STR_HALO_PARAM";
"spawn_marker" setMarkerPosLocal markers_reset;
((findDisplay HALO_IDD) displayCtrl HALO_IDC_JUMP) ctrlEnable false;

(findDisplay HALO_IDD) displayAddEventHandler ["Unload", {
    removeMissionEventHandler ["MapSingleClick", GVAR(haloMapHandler)];
    "spawn_marker" setMarkerPosLocal markers_reset;
    "spawn_marker" setMarkerTextLocal "";
}];
