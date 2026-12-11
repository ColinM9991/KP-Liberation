/*
    File: fn_player_toggleDeployMap.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Switches the map of the deploy dialog between its normal and its large size. Called by the map
        button.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay DEPLOY_IDD;
private _map = _display displayCtrl DEPLOY_IDC_MAP;
private _isFullMap = !GVAR(deployFullMap);

SVAR(deployFullMap, _isFullMap);

if (_isFullMap) then {
    (ctrlPosition (_display displayCtrl DEPLOY_IDC_FRAME)) params ["_frameX", "_frameY", "_frameWidth", "_frameHeight"];

    _map ctrlSetPosition [_frameX + _frameWidth, _frameY, DEPLOY_MAP_FULL_WIDTH, _frameHeight];
} else {
    _map ctrlSetPosition GVAR(deployMapPosition);
};

_map ctrlCommit DEPLOY_MAP_RESIZE_TIME;

[] call KPLIB_fnc_player_showDeployPosition;
