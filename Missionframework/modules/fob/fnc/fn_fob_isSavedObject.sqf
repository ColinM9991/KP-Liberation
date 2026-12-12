/*
    File: fn_fob_isSavedObject.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if an object near a FOB goes into the save: a living, resting object from the presets
        that was built, seized or captured during the campaign.

    Parameter(s):
        _object    - Object to check [OBJECT, defaults to objNull]
        _classes   - Lower case classnames that can be saved [ARRAY, defaults to []]

    Returns:
        Object is saved [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]],
    ["_classes", [], [[]]]
];

private _class = typeOf _object;
private _lowerClass = toLower _class;

_lowerClass in _classes
&& {alive _object}
&& {getObjectType _object >= SAVE_MIN_OBJECT_TYPE}
&& {speed _object < SAVE_MAX_SPEED}
&& {isNull attachedTo _object}
&& {(getPos _object) select 2 < SAVE_MAX_HEIGHT}
&& {!(_object getVariable ["KPLIB_edenObject", false])}
&& {!(_object getVariable ["KPLIB_preplaced", false])}
&& {!(_lowerClass in KPLIB_crates)}
&& {!(_lowerClass in KPLIB_storageBuildings)}
&& {!(_class in KPLIB_c_vehicles) || {_object getVariable ["KPLIB_seized", false]}}
&& {!(_lowerClass in KPLIB_o_allVeh_classes) || {_object getVariable ["KPLIB_captured", false]}}
