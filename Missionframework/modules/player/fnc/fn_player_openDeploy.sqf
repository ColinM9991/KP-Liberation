/*
    File: fn_player_openDeploy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the deploy dialog with a preview camera, the saved loadouts and the list of places to
        deploy to. The list is kept up to date while the dialog is open.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

SVAR(forceRedeploy, false);
SVAR(deployBackpack, backpack player);
SVAR(deployFullMap, false);
SVAR(deployPositions, []);
SVAR(deployLoadouts, [] call KPLIB_fnc_player_getSavedLoadouts);

createDialog "liberation_deploy";

private _display = findDisplay DEPLOY_IDD;
private _list = _display displayCtrl DEPLOY_IDC_LIST;
private _loadouts = _display displayCtrl DEPLOY_IDC_LOADOUTS;
private _target = "Sign_Arrow_Blue_F" createVehicleLocal getPosATL startbase;
private _camera = "camera" camCreate getPosATL startbase;

showCinemaBorder false;
camUseNVG false;
_target hideObject true;
_camera camSetTarget _target;
_camera cameraEffect ["internal", "back"];
_camera camCommit 0;

SVAR(deployCamera, _camera);
SVAR(deployTarget, _target);
SVAR(deployMapPosition, ctrlPosition (_display displayCtrl DEPLOY_IDC_MAP));

_loadouts lbAdd "--";

{
    _loadouts lbAdd (_x select 0);
} forEach GVAR(deployLoadouts);

_loadouts lbSetCurSel 0;

_list ctrlAddEventHandler ["LBSelChanged", {
    [] call KPLIB_fnc_player_showDeployPosition;
}];
_list ctrlAddEventHandler ["MouseButtonDblClick", {
    if (ctrlEnabled ((findDisplay DEPLOY_IDD) displayCtrl DEPLOY_IDC_BUTTON)) then {
        [] call KPLIB_fnc_player_deploy;
    };
}];
_display displayAddEventHandler ["Unload", {
    [] call KPLIB_fnc_player_closeDeploy;
}];

[] call KPLIB_fnc_player_updateDeployPositions;

[{
    params ["", "_handle"];

    if (isNull findDisplay DEPLOY_IDD) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
    };

    if (!alive player) exitWith {
        closeDialog 0;
    };

    [] call KPLIB_fnc_player_updateDeployPositions;
}, DEPLOY_REFRESH_INTERVAL] call CBA_fnc_addPerFrameHandler;
