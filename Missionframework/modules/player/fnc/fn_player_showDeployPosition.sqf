/*
    File: fn_player_showDeployPosition.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Points the preview camera and the map of the deploy dialog at the selected place.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay DEPLOY_IDD;
private _index = lnbCurSelRow (_display displayCtrl DEPLOY_IDC_LIST);
private _entry = [GVAR(deployPositions), _index, []] call KPLIB_fnc_core_selectOrDefault;

if (_entry isEqualTo []) exitWith {};

private _target = GVAR(deployTarget);
private _camera = GVAR(deployCamera);
private _map = _display displayCtrl DEPLOY_IDC_MAP;

_target setPosATL (_entry select DEPLOY_ENTRY_POSITION);

[] call KPLIB_fnc_player_updateDeployButton;

private _position = getPosATL _target;
private _nearby = count ([_position, DEPLOY_NEARBY_RADIUS] call KPLIB_fnc_core_getNearbyPlayers);

"spawn_marker" setMarkerPosLocal _position;
ctrlMapAnimClear _map;
_map ctrlMapAnimAdd [0.5, DEPLOY_MAP_ZOOM, _position];
ctrlMapAnimCommit _map;

(_display displayCtrl DEPLOY_IDC_STATUS) ctrlSetText format [localize "STR_DEPLOY_STATUS", _entry select DEPLOY_ENTRY_LABEL, _nearby];

([DEPLOY_PREVIEW_FOB, DEPLOY_PREVIEW_BASE] select (_index == 0)) params ["_startDistance", "_endDistance", "_altitude"];

_camera camSetPos (_position vectorAdd [DEPLOY_PREVIEW_OFFSET_X, _startDistance, _altitude]);
_camera camCommit 0;
_camera camSetPos (_position vectorAdd [DEPLOY_PREVIEW_OFFSET_X, -_endDistance, _altitude]);
_camera camCommit DEPLOY_PREVIEW_TIME;
