/*
    File: fn_player_canManageSquadMember.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells if the squad actions apply to a unit: an AI squad member on foot.

    Parameter(s):
        _member - Squad member [OBJECT, defaults to objNull]

    Returns:
        Squad actions apply [BOOL]
*/

params [
    ["_member", objNull, [objNull]]
];

alive _member && {!isPlayer _member} && {isNull objectParent _member}
