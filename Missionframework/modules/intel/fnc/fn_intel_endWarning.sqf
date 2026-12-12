/*
    File: fn_intel_endWarning.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Handler of KPLIB_enemy_event_operationLaunched and KPLIB_enemy_event_operationCancelled on the
        server. Removes the map marker of an intercepted raid. When the raid launched, the players are
        rewarded later if they still hold what it was sent against.

    Parameter(s):
        _type - Name of the operation [STRING, defaults to ""]
        _target - What the operation is run against [ANY, defaults to nil]
        _isLaunched - The operation launched [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_type", "", [""]],
    "_target",
    ["_isLaunched", false, [false]]
];

if (isNil "_target") exitWith {};

private _index = GVAR(warnings) findIf {(_x select 0) isEqualTo _target};

if (_index isEqualTo -1) exitWith {};

deleteMarker ((GVAR(warnings) deleteAt _index) select 1);

if (_isLaunched) then {
    [KPLIB_fnc_intel_rewardDefence, [_target select 0], DEFENCE_CHECK_DELAY] call CBA_fnc_waitAndExecute;
};
