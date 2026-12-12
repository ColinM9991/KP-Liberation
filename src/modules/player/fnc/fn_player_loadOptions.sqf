/*
    File: fn_player_loadOptions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the player options from their defaults and the values saved in the profile.
        Without saved options the settings of the former player menus are taken over.

    Parameter(s):
        None

    Returns:
        Options by name [HASHMAP]
*/

#include "..\defines.hpp"


private _options = createHashMapFromArray [
    ["viewFoot", viewDistance],
    ["viewVehicle", viewDistance],
    ["viewAir", viewDistance],
    ["objectView", OPTIONS_OBJECT_VIEW_MAX],
    ["targetFps", 0],
    ["terrain", OPTIONS_TERRAIN_DEFAULT],
    ["thirdPerson", 0],
    ["radio", 0],
    ["vehicleVolume", 1],
    ["mapMarkers", false],
    ["groupOverlay", false],
    ["nameTags", false]
];

private _saved = profileNamespace getVariable [OPTIONS_PROFILE_KEY, []];

if (_saved isEqualTo []) then {
    _saved = [] call KPLIB_fnc_player_getLegacyOptions;
};

{
    _x params [["_name", "", [""]], "_value"];

    if (_name in _options && {!isNil "_value"} && {_value isEqualType (_options get _name)}) then {
        _options set [_name, _value];
    };
} forEach _saved;

_options
