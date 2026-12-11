/*
    File: fn_player_deploy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Moves the player to the place selected in the deploy dialog, applies the selected loadout,
        closes the dialog and plays the deploy camera. Deploying to a mobile respawn starts its
        cooldown.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay DEPLOY_IDD;
private _entry = [GVAR(deployPositions), lbCurSel (_display displayCtrl DEPLOY_IDC_LIST), []] call KPLIB_fnc_core_selectOrDefault;

if (_entry isEqualTo [] || {!alive player}) exitWith {};

_entry params ["_name", "_position", ["_vehicle", objNull]];

if (isNull _vehicle) then {
    player setPosATL (_position vectorAdd [DEPLOY_SCATTER - random (2 * DEPLOY_SCATTER), DEPLOY_SCATTER - random (2 * DEPLOY_SCATTER), 0]);
} else {
    player setPosATL (_vehicle getPos [DEPLOY_VEHICLE_DISTANCE + random DEPLOY_VEHICLE_SCATTER, random 360]);
    SVAR(mobileRespawnTime, time + KPLIB_param_mobileRespawnCooldown);
};

private _loadoutIndex = lbCurSel (_display displayCtrl DEPLOY_IDC_LOADOUTS);

if (_loadoutIndex > 0) then {
    [GVAR(deployLoadouts) select (_loadoutIndex - 1)] call KPLIB_fnc_player_applySavedLoadout;
};

closeDialog 0;

[] call KPLIB_fnc_player_closeDeploy;
[_name] call KPLIB_fnc_player_playDeployCamera;
