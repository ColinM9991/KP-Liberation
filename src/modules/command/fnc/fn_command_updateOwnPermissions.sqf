/*
    File: fn_command_updateOwnPermissions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Caches the permission flags of the local player, so permission checks in action conditions stay cheap.

    Parameter(s):
        _permissions - Permissions of all known players [ARRAY, defaults to the replicated permissions]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_permissions", PGVAR(permissions, []), [[]]]
];

private _uid = getPlayerUID player;
private _index = _permissions findIf {(_x select PERMISSION_UID) isEqualTo _uid};
private _flags = [];

if (_index isNotEqualTo -1) then {
    _flags = +(_permissions select _index select PERMISSION_FLAGS);
};

SVAR(ownPermissions, _flags);
