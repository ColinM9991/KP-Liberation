/*
    File: fn_hud_updateAttack.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows where the running sector or FOB attack is and how long the players have to stop it.

    Parameter(s):
        _overlay - Overlay display [DISPLAY, defaults to displayNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_overlay", displayNull, [displayNull]]
];

private _attacks = ([] call KPLIB_fnc_campaign_getAttacks) apply {[markerPos (_x select 0), _x select 1]};
_attacks append ([] call KPLIB_fnc_fob_getAttacks);

private _hasAttack = _attacks isNotEqualTo [];
private _name = "";
private _timer = "";

if (_hasAttack) then {
    (_attacks select 0) params ["_position", "_endTime"];

    if (_position isNotEqualTo GVAR(attackPosition)) then {
        SVAR(attackPosition, _position);
        SVAR(attackName, [_position] call KPLIB_fnc_fob_getLocationName);
    };

    _name = format [localize "STR_HUD_ATTACK", GVAR(attackName)];
    _timer = [_endTime] call KPLIB_fnc_core_getAttackTimerText;
};

(_overlay displayCtrl IDC_ATTACK_BACKGROUND) ctrlShow _hasAttack;
(_overlay displayCtrl IDC_ATTACK_EDGE) ctrlShow _hasAttack;
(_overlay displayCtrl IDC_ATTACK_NAME) ctrlSetText _name;
(_overlay displayCtrl IDC_ATTACK_TIMER) ctrlSetText _timer;
