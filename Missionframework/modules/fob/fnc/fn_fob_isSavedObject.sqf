/*
    File: fn_fob_isSavedObject.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if an object near a FOB goes into the save.

    Parameter(s):
        _object - Object to check [OBJECT, defaults to objNull]

    Returns:
        Object is saved [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

private _class = typeOf _object;

alive _object
&& {speed _object < SAVE_MAX_SPEED}
&& {isNull attachedTo _object}
&& {(getPos _object) select 2 < SAVE_MAX_HEIGHT}
&& {!(_object getVariable ["KPLIB_edenObject", false])}
&& {!(_object getVariable ["KPLIB_preplaced", false])}
&& {!(_class in KPLIB_crates)}
&& {!(_class in KPLIB_storageBuildings)}
&& {!(_class in KPLIB_c_vehicles) || {_object getVariable ["KPLIB_seized", false]}}
&& {!(_class in KPLIB_o_allVeh_classes) || {_object getVariable ["KPLIB_captured", false]}}
