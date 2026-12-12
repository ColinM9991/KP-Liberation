/*
    File: fn_player_updateDeployButton.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Enables the deploy button of the deploy dialog, or blocks it while the selected FOB is under
        attack and deploying to attacked FOBs is not allowed.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay DEPLOY_IDD;
private _entry = [GVAR(deployPositions), lnbCurSelRow (_display displayCtrl DEPLOY_IDC_LIST), []] call KPLIB_fnc_core_selectOrDefault;

if (_entry isEqualTo []) exitWith {};

private _button = _display displayCtrl DEPLOY_IDC_BUTTON;
private _isBlocked = !KPLIB_param_attackedFobRespawn && {[_entry select DEPLOY_ENTRY_POSITION] call KPLIB_fnc_fob_isUnderAttack};

_button ctrlSetText localize (["STR_DEPLOY_BUTTON", "STR_DEPLOY_UNDERATTACK"] select _isBlocked);
_button ctrlEnable !_isBlocked;
