/*
    File: fn_intel_searchRoadblockCar.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_intel_event_carSearchRequested handler on the server. Searches a car stopped at the checkpoint and deals with what is found.

    Parameter(s):
        _car - Car [OBJECT, defaults to objNull]
        _player - Player who searched it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_car", objNull, [objNull]],
    ["_player", objNull, [objNull]]
];

if (
    !alive _car
    || {!(_car getVariable ["KPLIB_intel_roadblockWaiting", false])}
    || {(_player distance _car) > ROADBLOCK_SEARCH_RANGE * 2}
) exitWith {};

private _cargo = _car getVariable ["KPLIB_intel_cargo", "clean"];
private _intel = (createHashMapFromArray ROADBLOCK_CARGO_INTEL) getOrDefault [_cargo, 0];

_car setVariable ["KPLIB_intel_cargo", "searched"];

if (_intel > 0) then {
    [_intel] call KPLIB_fnc_intel_addIntel;
};

if (_cargo in ["suspect", "bomber"]) then {
    private _driver = driver _car;

    _car setVariable ["KPLIB_intel_roadblockWaiting", false, true];
    unassignVehicle _driver;
    moveOut _driver;
    _driver setCaptive true;
    ["KPLIB_core_event_animationRequested", [_driver, "AmovPercMstpSsurWnonDnon"]] call CBA_fnc_globalEvent;

    [{
        [{
            !([_this select 0, ROADBLOCK_PLAYER_RANGE] call KPLIB_fnc_core_isPlayerNear)
        }, {
            params ["_car", "_driver"];

            deleteVehicle _driver;
            deleteVehicle _car;
        }, _this] call CBA_fnc_waitUntilAndExecute;
    }, [_car, _driver], ROADBLOCK_DETAIN_TIME] call CBA_fnc_waitAndExecute;
} else {
    [_car] call KPLIB_fnc_intel_releaseRoadblockCar;
};

["KPLIB_intel_event_warningIssued", [format ["STR_SECONDARY_ROADBLOCK_%1", toUpperANSI _cargo], [_intel]], _player] call CBA_fnc_targetEvent;
