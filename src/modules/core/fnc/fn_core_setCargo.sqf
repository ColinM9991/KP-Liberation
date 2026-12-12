/*
    File: fn_core_setCargo.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Replaces the cargo inventory of an object with cargo read by core_getCargo.

    Parameter(s):
        _object - Object to fill [OBJECT, defaults to objNull]
        _cargo - Cargo from core_getCargo [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_object", objNull, [objNull]],
    ["_cargo", [], [[]]]
];

if (isNull _object) exitWith {};

_cargo params [
    ["_magazines", [], [[]]],
    ["_items", [[], []], [[]]],
    ["_weapons", [], [[]]],
    ["_backpacks", [[], []], [[]]],
    ["_containers", [], [[]]]
];

clearWeaponCargoGlobal _object;
clearMagazineCargoGlobal _object;
clearItemCargoGlobal _object;
clearBackpackCargoGlobal _object;

{
    _x params ["_class", "_ammo"];
    _object addMagazineAmmoCargo [_class, 1, _ammo];
} forEach _magazines;

_items params [["_itemClasses", [], [[]]], ["_itemCounts", [], [[]]]];
{
    _object addItemCargoGlobal [_x, _itemCounts select _forEachIndex];
} forEach _itemClasses;

{
    _object addWeaponWithAttachmentsCargoGlobal [_x, 1];
} forEach _weapons;

_backpacks params [["_backpackClasses", [], [[]]], ["_backpackCounts", [], [[]]]];
{
    _object addBackpackCargoGlobal [_x, _backpackCounts select _forEachIndex];
} forEach _backpackClasses;

private _restored = everyContainer _object;
{
    _x params ["_class", "_containerCargo"];

    private _index = _restored findIf {(_x select 0) isEqualTo _class};

    if (_index isNotEqualTo -1) then {
        [(_restored deleteAt _index) select 1, _containerCargo] call KPLIB_fnc_core_setCargo;
    };
} forEach _containers;
