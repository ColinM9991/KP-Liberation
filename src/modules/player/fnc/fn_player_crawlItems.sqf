/*
    File: fn_player_crawlItems.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Collects the classnames of every weapon, magazine, item and backpack an arsenal can offer
        from the game config.

    Parameter(s):
        None

    Returns:
        Weapons, magazines, items and backpacks [ARRAY]
*/

private _cached = uiNamespace getVariable "KPLIB_player_crawledItems";

if (!isNil "_cached") exitWith {_cached};

private _weapons = [];
private _magazines = [];
private _items = [];
private _backpacks = [];

{
    {
        private _class = configName _x;
        (_class call BIS_fnc_itemType) params ["_category", "_type"];

        switch (_category) do {
            case "Weapon": {
                if ((_class call BIS_fnc_baseWeapon) isEqualTo _class) then {
                    _weapons pushBackUnique _class;
                };
            };
            case "Mine";
            case "Magazine": {
                _magazines pushBackUnique _class;
            };
            case "Item";
            case "Equipment": {
                if (_type isEqualTo "Backpack") then {
                    _backpacks pushBackUnique _class;
                } else {
                    _items pushBackUnique _class;
                };
            };
        };
    } forEach ("getNumber (_x >> 'scope') isEqualTo 2" configClasses _x);
} forEach [
    configFile >> "CfgWeapons",
    configFile >> "CfgMagazines",
    configFile >> "CfgVehicles",
    configFile >> "CfgGlasses"
];

private _crawled = [_weapons, _magazines, _items, _backpacks];

uiNamespace setVariable ["KPLIB_player_crawledItems", _crawled];

_crawled
