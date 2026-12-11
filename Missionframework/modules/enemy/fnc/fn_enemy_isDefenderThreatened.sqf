/*
    File: fn_enemy_isDefenderThreatened.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a position holding unit has a reason to leave its position.

    Parameter(s):
        _unit - Position holding unit [OBJECT, defaults to objNull]

    Returns:
        Unit should start moving [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

private _sector = _unit getVariable ["KPLIB_enemy_defendedSector", ""];

if (damage _unit > DEFENDER_MAX_DAMAGE || {_sector in ([] call KPLIB_fnc_campaign_getPlayerSectors)}) exitWith {true};

private _range = [_sector] call KPLIB_fnc_enemy_getDefenderRange;

(((getPos _unit) nearEntities ["Man", _range]) findIf {side _x == KPLIB_side_player}) > -1
