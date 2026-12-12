/*
    File: fn_fob_saveObjects.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the buildings and vehicles with their state, the AI groups and the mines around every FOB to the save data.

    Parameter(s):
        _data - Save data to fill [HASHMAP, defaults to empty hashmap]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_data", createHashMap, [createHashMap]]
];

private _classes = GVAR(savedClasses);
private _range = KPLIB_range_fob * SAVE_RANGE_FACTOR;
private _objects = [];
private _groups = [];
private _mines = [];

private _placed = GVAR(placedObjects) select {!isNull _x};
private _candidates = (_placed + (vehicles - _placed)) select {(typeOf _x) in _classes};

SVAR(placedObjects, _placed);

private _footGroups = allGroups select {
    side _x isEqualTo KPLIB_side_player
    && {isNull objectParent (leader _x)}
    && {((units _x) findIf {alive _x}) isNotEqualTo -1}
};

{
    private _fob = _x;

    {
        private _class = typeOf _x;
        private _hasCrew = ((crew _x) findIf {!isPlayer _x}) isNotEqualTo -1 && {_class in KPLIB_b_allVeh_classes};

        _objects pushBack [_class, getPosWorld _x, vectorDirVisual _x, vectorUpVisual _x, _hasCrew, [_x] call KPLIB_fnc_fob_getVehicleState];
    } forEach ((_candidates inAreaArray [_fob, _range, _range]) select {[_x] call KPLIB_fnc_fob_isSavedObject});

    {
        private _units = (units _x) select {
            !isPlayer _x && {alive _x} && {!(typeOf _x in KPLIB_o_inf_classes)} && {!(typeOf _x in KPLIB_o_militiaInfantry)}
        };

        _groups pushBack [getPosATL (leader _x), _units apply {typeOf _x}];
    } forEach (_footGroups select {_fob distance2D (leader _x) < _range});

    {
        _mines pushBack [getPosWorld _x, [vectorDirVisual _x, vectorUpVisual _x], typeOf _x, _x mineDetectedBy KPLIB_side_player];
    } forEach ((allMines inAreaArray [_fob, _range, _range]) select {isNil {_x getVariable "KPLIB_civilian_iedSite"}});
} forEach PGVAR(fobs, []);

_data set ["objects", _objects];
_data set ["aiGroups", _groups];
_data set ["mines", _mines];
