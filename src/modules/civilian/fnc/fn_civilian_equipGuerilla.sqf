/*
    File: fn_civilian_equipGuerilla.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Replaces the gear of a unit with the guerilla equipment of a resistance tier.

    Parameter(s):
        _unit - Guerilla [OBJECT, defaults to objNull]
        _tier - Resistance tier between 1 and 3 [NUMBER, defaults to 1]

    Returns:
        Nothing
*/

params [
    ["_unit", objNull, [objNull]],
    ["_tier", 1, [0]]
];

private _gear = {
    selectRandom (missionNamespace getVariable [format ["KPLIB_r_%1_%2", _this, _tier], []])
};

_unit setUnitLoadout (configFile >> "EmptyLoadout");

_unit forceAddUniform ("uniforms" call _gear);
_unit addItemToUniform "FirstAidKit";
_unit addItemToUniform "MiniGrenade";
_unit addVest ("vests" call _gear);
_unit addHeadgear ("headgear" call _gear);

if (_tier > 1) then {
    _unit addGoggles (selectRandom KPLIB_r_facegear);
};

{
    _unit linkItem _x;
} forEach ["ItemMap", "ItemCompass", "ItemWatch", "ItemRadio"];

("weapons" call _gear) params ["_weapon", "_magazine", "_magazines", "_optic", "_accessory"];

_unit addWeapon _weapon;
for "_index" from 1 to _magazines do {
    _unit addItemToVest _magazine;
};
_unit addPrimaryWeaponItem _optic;
_unit addPrimaryWeaponItem _accessory;

if (_tier > 1 && {(random 100) <= KPLIB_resistance_at_chance}) then {
    _unit addBackpack "B_FieldPack_cbr";
    for "_index" from 1 to 3 do {
        _unit addItemToBackpack "RPG7_F";
    };
    _unit addWeapon "launch_RPG7_F";
};
