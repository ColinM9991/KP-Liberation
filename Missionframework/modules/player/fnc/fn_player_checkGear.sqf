/*
    File: fn_player_checkGear.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes every item from the player that the arsenal preset does not allow, tells the player
        what was removed and reports it to the server.

    Parameter(s):
        _backpack - Backpack class that is left alone because the player already carried it [STRING, defaults to ""]

    Returns:
        Nothing was removed [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_backpack", "", [""]]
];

private _allowed = KPLIB_arsenalAllowed;
private _removed = [];

{
    _x params ["_item", "_remove"];

    if !(toLowerANSI _item in _allowed) then {
        _removed pushBack _item;
        call _remove;
    };
} forEach [
    [headgear player, {removeHeadgear player}],
    [goggles player, {removeGoggles player}],
    [uniform player, {removeUniform player}],
    [vest player, {removeVest player}]
];

if (backpack player != _backpack && {!(toLowerANSI (backpack player) in _allowed)}) then {
    _removed pushBack (backpack player);
    removeBackpack player;
};

private _containers = [uniformContainer player, vestContainer player, backpackContainer player];

private _items = assignedItems player;
{
    _items append ((getItemCargo _x) select 0);
} forEach _containers;
_items = _items apply {toLowerANSI _x};
{
    _removed pushBack _x;
    player unassignItem _x;
    player removeItems _x;
} forEach ((_items arrayIntersect _items) select {!(_x in _allowed) && {!([_x] call KPLIB_fnc_core_isRadio)}});

private _magazines = [];
{
    _magazines append ((getMagazineCargo _x) select 0);
} forEach _containers;
_magazines = _magazines apply {toLowerANSI _x};
{
    _removed pushBack _x;
    player removeMagazines _x;
} forEach ((_magazines arrayIntersect _magazines) select {!(_x in _allowed)});

{
    if (!isNull _x) then {
        _removed append ([_x] call KPLIB_fnc_player_checkWeaponCargo);
    };
} forEach _containers;

{
    _removed pushBack _x;
    player removeWeapon _x;
} forEach (((weapons player) apply {toLowerANSI ([_x] call BIS_fnc_baseWeapon)}) select {!(_x in _allowed)});

{
    _x params ["_attachments", "_remove"];

    {
        _removed pushBack _x;
        _x call _remove;
    } forEach ((_attachments apply {toLowerANSI _x}) select {!(_x in _allowed)});
} forEach [
    [primaryWeaponItems player + primaryWeaponMagazine player, {player removePrimaryWeaponItem _this}],
    [secondaryWeaponItems player + secondaryWeaponMagazine player, {player removeSecondaryWeaponItem _this}],
    [handgunItems player + handgunMagazine player, {player removeHandgunItem _this}]
];

_removed = (_removed arrayIntersect _removed) - [""];

if (_removed isEqualTo []) exitWith {true};

["KPLIB_player_event_gearRemoved", [player, _removed]] call CBA_fnc_serverEvent;
[format [localize "STR_BLACKLISTED_ITEM_FOUND", _removed joinString "\n"], GEAR_HINT_DURATION] call KPLIB_fnc_core_showHint;

false
