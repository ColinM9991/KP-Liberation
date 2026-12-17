/*
    File: fn_build_preInit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-01-24
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers the build menu and construction events.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\ui\defines.hpp"
#include "..\defines.hpp"

["KPLIB_build_event_objectMoved", {
    params [
        ["_object", objNull, [objNull]],
        ["_position", [], [[]], 3],
        ["_vectorDirAndUp", [], [[]], 2]
    ];

    if (!local _object || {_position isEqualTo []} || {_vectorDirAndUp isEqualTo []}) exitWith {};

    _object setVectorDirAndUp _vectorDirAndUp;
    _object setPosWorld _position;
    _object setVelocity [0, 0, 0];
}] call CBA_fnc_addEventHandler;

if (isServer) then {
    ["KPLIB_build_event_fobBuildRequested", {
        params [
            ["_player", objNull, [objNull]],
            ["_source", objNull, [objNull]]
        ];

        if (_player distance _source <= BUILD_FOB_ACTION_RADIUS && {[_player] call KPLIB_fnc_build_canConstruct}) then {
            [_player, _source] call KPLIB_fnc_fob_beginPlacement;
        };
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_build_event_buildConfirmed", {
        params [
            "",
            ["_player", objNull, [objNull]],
            ["_event", [], [[]]]
        ];

        _this call KPLIB_fnc_build_confirmBuildServer;

        if ((_event param [0, ""]) isEqualTo "KPLIB_build_event_fobCreated") then {
            ["KPLIB_fob_event_placementEnded", [_player, _event param [1, -1]]] call CBA_fnc_localEvent;
        };
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_build_event_editsConfirmed", KPLIB_fnc_build_confirmEditsServer] call CBA_fnc_addEventHandler;

    ["KPLIB_build_event_itemBuilt", {
        private _vehicle = _this;

        if (_vehicle isKindOf "Man") then {
            ["stats_blufor_soldiers_recruited"] call KPLIB_fnc_campaign_addStat;
        } else {
            if !(_vehicle isKindOf "Building") then {
                ["stats_blufor_vehicles_built"] call KPLIB_fnc_campaign_addStat;
            };
        };
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_build_event_sectorStorageCreated", {
        params [
            ["_vehicle", objNull, [objNull]],
            "",
            ["_player", objNull, [objNull]]
        ];

        if (([KPLIB_range_fob, getPosATL _vehicle] call KPLIB_fnc_campaign_getNearestSector) isEqualTo "") exitWith {
            deleteVehicle _vehicle;
            [format ["Rejected sector storage from %1 at %2", name _player, getPosATL _vehicle], "BUILD"] call KPLIB_fnc_core_log;
        };

        _vehicle setVariable ["KPLIB_storage_type", 1, true];
        ["KPLIB_resources_event_storageChanged", []] call CBA_fnc_serverEvent;
    }] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
    ["KPLIB_build_event_itemsSkipped", {
        params [
            ["_skipped", 0, [0]]
        ];

        [format [localize "STR_BUILD_ITEMS_SKIPPED", _skipped]] call CBA_fnc_notify;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_build_event_editsSkipped", {
        params [
            ["_skipped", 0, [0]]
        ];

        [format [localize "STR_BUILD_EDITS_SKIPPED", _skipped]] call CBA_fnc_notify;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_build_event_objectPlaced", {
        GVAR(buildCart) pushBack (_this);

        private _display = GVAR(display);
        private _buildCartList = _display displayCtrl BUILD_CART_IDC;

        private _className = _this getVariable ["KPLIB_build_className", typeOf _this];

        ([_className] call KPLIB_fnc_build_getItemDetails) params ["_displayName", "_iconPath"];
        (_this getVariable ["KPLIB_buildPrice", [0, 0, 0]]) params ["_supplyCost", "_ammoCost", "_fuelCost"];

        private _rowIndex = _buildCartList lnbAddRow [_displayName, str _supplyCost, str _ammoCost, str _fuelCost];

        if (_iconPath isNotEqualTo "") then {
            _buildCartList lnbSetPicture[[_rowIndex, 0], _iconPath];
        };

        [] call KPLIB_fnc_build_refreshBuildList;
        [] call KPLIB_fnc_build_refreshHeader;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_build_event_objectRemoved", {
        private _buildCart = GVAR(buildCart);
        private _rowIndex = _buildCart find _this;

        if (_rowIndex isEqualTo -1) exitWith {};

        private _display = GVAR(display);
        private _buildCartList = _display displayCtrl BUILD_CART_IDC;

        _buildCart deleteAt _rowIndex;
        _buildCartList lnbDeleteRow _rowIndex;
        _buildCartList lnbSetCurSelRow -1;

        [] call KPLIB_fnc_build_refreshBuildList;
        [] call KPLIB_fnc_build_refreshHeader;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_fob_event_placementGranted", KPLIB_fnc_build_beginFob] call CBA_fnc_addEventHandler;

    ["KPLIB_build_event_sectorStorageRequested", {
        [
            KPLIB_b_smallStorage,
            _this,
            KPLIB_range_fob,
            "KPLIB_build_event_sectorStorageCreated"
        ] call KPLIB_fnc_build_beginSingle;
    }] call CBA_fnc_addEventHandler;

    ["KPLIB_core_event_playerReady", {
        params [
            ["_player", objNull, [objNull]]
        ];

        _player addEventHandler ["Killed", {
            if (KPLIB_isBuilding) then {
                [] call KPLIB_fnc_build_end;
            };
        }];
    }] call CBA_fnc_addEventHandler;
};

KPLIB_isBuilding = false;
