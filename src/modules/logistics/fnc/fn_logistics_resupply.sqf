/*
    File: fn_logistics_resupply.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Repairs, rearms and refuels the vehicle the local player commands while it stands near a
        matching support vehicle or building. Used when ACE is not loaded and stops once the player is on foot.

    Parameter(s):
        _arguments - Unused [ANY]
        _handle - Handle of the per frame handler [NUMBER]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params ["", "_handle"];

private _vehicle = objectParent player;
private _messages = [];

if (
    !isNull _vehicle
    && {effectiveCommander _vehicle isEqualTo player}
    && {speed _vehicle < RESUPPLY_MAX_SPEED}
    && {(getPosATL _vehicle select 2) < RESUPPLY_MAX_ALTITUDE}
) then {
    private _isNear = {(_vehicle nearEntities [_this, RESUPPLY_RADIUS]) isNotEqualTo []};
    private _ticker = GVAR(rearmTicker);

    if (damage _vehicle > 0 && {vehicle_repair_sources call _isNear}) then {
        private _damage = 0 max (damage _vehicle - RESUPPLY_REPAIR_STEP);

        _vehicle setDamage _damage;
        _messages pushBack format ["%1 : %2%3", localize "STR_REPAIRING", round (100 - _damage * 100), "%"];
    };

    if (_ticker < RESUPPLY_REARM_TIME && {vehicle_rearm_sources call _isNear}) then {
        _ticker = _ticker + 1;
        SVAR(rearmTicker, _ticker);

        if (_ticker >= RESUPPLY_REARM_TIME) then {
            ["KPLIB_core_event_ammoChangeRequested", [_vehicle, 1], _vehicle] call CBA_fnc_targetEvent;
        };

        _messages pushBack format [localize "STR_REARMING", RESUPPLY_REARM_TIME - _ticker];
    };

    if (fuel _vehicle < 1 - RESUPPLY_REFUEL_STEP && {vehicle_refuel_sources call _isNear}) then {
        ["KPLIB_core_event_fuelChangeRequested", [_vehicle, fuel _vehicle + RESUPPLY_REFUEL_STEP], _vehicle] call CBA_fnc_targetEvent;
        _messages pushBack format ["%1 : %2%3", localize "STR_REFUELING", round (fuel _vehicle * 100), "%"];
    };
} else {
    SVAR(rearmTicker, 0);
};

private _text = _messages joinString " - ";

if (_text isNotEqualTo "" || {GVAR(resupplyShown)}) then {
    titleText [_text, "PLAIN DOWN"];
};

SVAR(resupplyShown, _text isNotEqualTo "");

if (isNull _vehicle) then {
    [_handle] call CBA_fnc_removePerFrameHandler;
    SVAR(resupplyRunning, false);
};
