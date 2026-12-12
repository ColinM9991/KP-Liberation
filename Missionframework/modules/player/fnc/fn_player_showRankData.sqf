/*
    File: fn_player_showRankData.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the rank, score and playtime of the player from the KP Ranks mod in the player options dialog,
        or a note that the mod is not loaded.

    Parameter(s):
        _display - Player options dialog [DISPLAY, defaults to displayNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_display", displayNull, [displayNull]]
];

private _hasRanks = isClass (configFile >> "CfgPatches" >> "KP_Ranks");
private _rankName = if (_hasRanks) then {
    [] call KPR_fnc_getRankName
} else {
    getText (configFile >> "CfgRanks" >> str rankId player >> "displayName")
};

(_display displayCtrl OPTIONS_IDC_INSIGNIA) ctrlSetText format [UI_ICON_RANK, toLowerANSI rank player];
(_display displayCtrl OPTIONS_IDC_PLAYER_NAME) ctrlSetText name player;
(_display displayCtrl OPTIONS_IDC_PLAYER_SUB) ctrlSetText format ["%1 · %2", _rankName, groupId group player];

{
    (_display displayCtrl _x) ctrlShow _hasRanks;
} forEach OPTIONS_IDCS_RANK;
(_display displayCtrl OPTIONS_IDC_NO_RANKS) ctrlShow !_hasRanks;

if (!_hasRanks) exitWith {};

private _score = if (KPR_levelSystem) then {
    str ([] call KPR_fnc_getScore)
} else {
    localize "STR_KPPLM_NOLVLSYSTEM"
};

(_display displayCtrl OPTIONS_IDC_RANK) ctrlSetText _rankName;
(_display displayCtrl OPTIONS_IDC_SCORE) ctrlSetText _score;
(_display displayCtrl OPTIONS_IDC_PLAYTIME) ctrlSetText ([] call KPR_fnc_getPlaytime);
