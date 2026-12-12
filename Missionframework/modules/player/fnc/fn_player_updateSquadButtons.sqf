/*
    File: fn_player_updateSquadButtons.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Enables the buttons of the squad management dialog that fit the selected member and the
        action waiting for confirmation.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay SQUAD_IDD;
private _pending = GVAR(squadAction) isNotEqualTo "";
private _manageable = !_pending && {[GVAR(squadSelected)] call KPLIB_fnc_player_canManageSquadMember};

(_display displayCtrl SQUAD_IDC_RESUPPLY) ctrlEnable _manageable;
(_display displayCtrl SQUAD_IDC_REMOVE) ctrlEnable (_manageable && {leader group player isEqualTo player});
(_display displayCtrl SQUAD_IDC_DEPLOY) ctrlEnable _manageable;
(_display displayCtrl SQUAD_IDC_DEPLOY) ctrlShow !_pending;
(_display displayCtrl SQUAD_IDC_CONFIRM) ctrlShow _pending;
(_display displayCtrl SQUAD_IDC_CANCEL) ctrlShow _pending;
