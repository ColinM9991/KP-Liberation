/*
    File: fn_hud_updateActiveSectors.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lists the active sectors while the enemy unit cap is reached, and warns the player once that
        further sectors will not spawn their garrison.

    Parameter(s):
        _overlay - Overlay display [DISPLAY, defaults to displayNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_overlay", displayNull, [displayNull]]
];

private _isOverloaded = ([] call KPLIB_fnc_core_getEnemyCount) >= KPLIB_cap_enemySide;
private _text = " ";

if (_isOverloaded) then {
    private _playerSectors = [] call KPLIB_fnc_campaign_getPlayerSectors;
    private _lines = ([] call KPLIB_fnc_campaign_getActiveSectors) apply {
        private _isPlayer = _x in _playerSectors;

        format [
            "<t align='left'><img image='%1'/> %2</t><t align='right' color='#99ffffff'>%3</t>",
            [SECTOR_SQUARE_ENEMY, SECTOR_SQUARE_PLAYER] select _isPlayer,
            markerText _x,
            localize (["STR_HUD_ENEMY", "STR_HUD_HELD"] select _isPlayer)
        ]
    };

    _text = _lines joinString "<br/>";

    if !(GVAR(overloadHintShown)) then {
        hint localize "STR_OVERLOAD_HINT";
        SVAR(overloadHintShown, true);
    };
};

(_overlay displayCtrl IDC_ACTIVE_SECTORS_BACKGROUND) ctrlShow _isOverloaded;
(_overlay displayCtrl IDC_ACTIVE_SECTORS_TITLE) ctrlShow _isOverloaded;
(_overlay displayCtrl IDC_ACTIVE_SECTORS) ctrlSetStructuredText parseText _text;
