/*
    File: fn_player_showSquadMember.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the squad member selected in the squad management dialog: map position, camera, name,
        class, health, distance, weapons, ammunition and vehicle seat.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay SQUAD_IDD;

if (isNull _display) exitWith {};

private _index = lbCurSel (_display displayCtrl SQUAD_IDC_LIST);
private _members = GVAR(squadMembers);
private _member = objNull;

if (_index >= 0 && {_index < count _members}) then {
    _member = _members select _index;
};

SVAR(squadSelected, _member);

if (isNull _member) exitWith {
    {
        (_display displayCtrl _x) ctrlSetText "";
    } forEach SQUAD_IDC_INFO;

    SVAR(squadAction, "");
    [] call KPLIB_fnc_player_updateSquadButtons;
};

private _map = _display displayCtrl SQUAD_IDC_MAP;
"spawn_marker" setMarkerPosLocal (getPos _member);
ctrlMapAnimClear _map;
_map ctrlMapAnimAdd [0, SQUAD_MAP_ZOOM, getPos _member];
ctrlMapAnimCommit _map;

private _vehicle = objectParent _member;
private _view = [_member, _vehicle];

if (_view isNotEqualTo GVAR(squadView)) then {
    private _camera = GVAR(squadCamera);
    private _target = GVAR(squadTarget);

    SVAR(squadView, _view);

    if (isNull _vehicle) then {
        _target attachTo [_member, SQUAD_TARGET_UNIT, "neck"];
        _camera attachTo [_member, SQUAD_CAMERA_UNIT, "neck"];
    } else {
        _target attachTo [_vehicle, SQUAD_TARGET_VEHICLE];
        _camera attachTo [_vehicle, SQUAD_CAMERA_VEHICLE];
    };

    _camera camCommit 0;
};

private _damage = damage _member;
private _health = _display displayCtrl SQUAD_IDC_HEALTH;

(_display displayCtrl SQUAD_IDC_NAME) ctrlSetText ([_member, true] call KPLIB_fnc_player_getUnitName);
(_display displayCtrl SQUAD_IDC_CLASS) ctrlSetText (getText (configOf _member >> "displayName"));
(_display displayCtrl SQUAD_IDC_DISTANCE) ctrlSetText (format ["%1 %2m", localize "STR_DISTANCE", round (player distance _member)]);

_health ctrlSetText (format ["%1 %2%3", localize "STR_HEALTH", round (100 - (_damage * 100)), "%"]);
_health ctrlSetTextColor (switch (true) do {
    case (_damage > 0.8): {[1, 0, 0, 1]};
    case (_damage > 0.6): {[1, 0.5, 0, 1]};
    case (_damage > 0.4): {[1, 1, 0, 1]};
    default {[1, 1, 1, 1]};
});

{
    _x params ["_weapon", "_loaded", "_label", "_weaponIdc", "_ammoIdc"];

    private _name = localize "STR_NONE";
    private _magazines = 0;

    if (_weapon isNotEqualTo "") then {
        _name = getText (configFile >> "CfgWeapons" >> _weapon >> "displayName");

        if (_loaded isNotEqualTo []) then {
            private _class = _loaded select 0;
            _magazines = 1 + ({_x == _class} count (magazines _member));
        };
    };

    (_display displayCtrl _weaponIdc) ctrlSetText (format ["%1: %2", localize _label, _name]);
    (_display displayCtrl _ammoIdc) ctrlSetText (format ["%1: %2", localize "STR_AMMO", _magazines]);
} forEach [
    [primaryWeapon _member, primaryWeaponMagazine _member, "STR_PRIMARY_WEAPON", SQUAD_IDC_PRIMARY, SQUAD_IDC_PRIMARY_AMMO],
    [secondaryWeapon _member, secondaryWeaponMagazine _member, "STR_SECONDARY_WEAPON", SQUAD_IDC_SECONDARY, SQUAD_IDC_SECONDARY_AMMO]
];

private _seat = "";

if (!isNull _vehicle) then {
    private _role = switch (_member) do {
        case (commander _vehicle): {"STR_COMMANDER"};
        case (gunner _vehicle): {"STR_GUNNER"};
        case (driver _vehicle): {"STR_DRIVER"};
        default {"STR_PASSENGER"};
    };

    _seat = format ["%1 (%2)", localize _role, getText (configOf _vehicle >> "displayName")];
};

(_display displayCtrl SQUAD_IDC_VEHICLE) ctrlSetText _seat;

[] call KPLIB_fnc_player_updateSquadButtons;
