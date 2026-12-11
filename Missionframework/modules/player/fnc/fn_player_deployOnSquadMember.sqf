/*
    File: fn_player_deployOnSquadMember.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Puts the player in the place of a squad member: the member is removed and the player takes
        its position, its wounds and, when the player is unarmed, its loadout.

    Parameter(s):
        _member - Squad member [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_member", objNull, [objNull]]
];

closeDialog 0;

if (primaryWeapon player isEqualTo "" && {secondaryWeapon player isEqualTo ""}) then {
    player setUnitLoadout [getUnitLoadout _member, true];
};

private _damage = damage _member;

if (_damage > SQUAD_SWAP_DAMAGE_THRESHOLD) then {
    player setDamage (_damage min SQUAD_SWAP_DAMAGE_LIMIT);
};

private _position = getPosATL _member;
private _direction = getDir _member;

deleteVehicle _member;

[{
    params ["_position", "_direction"];

    player setPosATL _position;
    player setDir _direction;

    [localize "STR_SQUAD_DEPLOY"] call KPLIB_fnc_player_playDeployCamera;
}, [_position, _direction]] call CBA_fnc_execNextFrame;
