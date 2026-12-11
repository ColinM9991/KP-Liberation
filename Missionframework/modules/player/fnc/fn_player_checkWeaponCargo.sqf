/*
    File: fn_player_checkWeaponCargo.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes the weapons, attachments and loaded magazines the arsenal preset does not allow from
        a uniform, vest or backpack. Allowed weapons are put back without their disallowed parts.

    Parameter(s):
        _container - Uniform, vest or backpack container [OBJECT, defaults to objNull]

    Returns:
        Removed classes [ARRAY]
*/

params [
    ["_container", objNull, [objNull]]
];

if (isNull _container) exitWith {[]};

private _allowed = KPLIB_arsenalAllowed;
private _removed = [];
private _weapons = weaponsItemsCargo _container;

clearWeaponCargoGlobal _container;

{
    _x params ["_weapon", "_muzzle", "_pointer", "_optic", "_magazine", "_secondaryMagazine", "_bipod"];

    if (toLower ([_weapon] call BIS_fnc_baseWeapon) in _allowed) then {
        private _components = _weapon call KPLIB_fnc_getWeaponComponents;
        private _base = _components select 0;

        if (_base isEqualTo "") then {
            _base = _weapon;
        };

        private _preset = [[], _components] select (_base == _weapon);

        _container addWeaponCargoGlobal [_base, 1];

        {
            if !(toLower _x in _preset) then {
                if (toLower _x in _allowed) then {
                    _container addItemCargoGlobal [_x, 1];
                } else {
                    _removed pushBack _x;
                };
            };
        } forEach [_muzzle, _pointer, _optic, _bipod];

        {
            _x params [["_class", ""], ["_ammo", 0]];

            if (_class isNotEqualTo "") then {
                if (toLower _class in _allowed) then {
                    _container addMagazineAmmoCargo [_class, 1, _ammo];
                } else {
                    _removed pushBack _class;
                };
            };
        } forEach [_magazine, _secondaryMagazine];
    } else {
        _removed pushBack _weapon;
    };
} forEach _weapons;

_removed
