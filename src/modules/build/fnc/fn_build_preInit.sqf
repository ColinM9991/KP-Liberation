/*
    File: fn_build_preInit.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-24
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        No description added yet.
    
    Parameter(s):
        _localVariable - Description [DATATYPE, defaults to DEFAULTVALUE]
    
    Returns:
        Function reached the end [BOOL]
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
	["KPLIB_build_event_buildConfirmed", KPLIB_fnc_build_confirmBuildServer] call CBA_fnc_addEventHandler;
	["KPLIB_build_event_editsConfirmed", KPLIB_fnc_build_confirmEditsServer] call CBA_fnc_addEventHandler;

	["KPLIB_build_event_itemBuilt", {
		private _vehicle = _this;
		if (_vehicle isKindOf "Man") then {
            ["stats_blufor_soldiers_recruited"] call KPLIB_fnc_campaign_addStat;
        } else {
            if (!( _vehicle isKindOf "Building" )) then {
                ["stats_blufor_vehicles_built"] call KPLIB_fnc_campaign_addStat;
            };
        };

	}] call CBA_fnc_addEventHandler;

	["KPLIB_build_event_sectorStorageCreated", {
		params ["_vehicle", "", "_player"];

		if (([KPLIB_range_fob, getPosATL _vehicle] call KPLIB_fnc_campaign_getNearestSector) isEqualTo "") exitWith {
			deleteVehicle _vehicle;
			[format ["Rejected sector storage from %1 at %2", name _player, getPosATL _vehicle], "BUILD"] call KPLIB_fnc_core_log;
		};

		_vehicle setVariable ["KPLIB_storage_type", 1, true];
		["KPLIB_resources_event_storageChanged", []] call CBA_fnc_serverEvent;
	}] call CBA_fnc_addEventHandler;

	["KPLIB_build_event_fobCreated", {
		params ["_vehicle", "_fobBox", "_player"];

		private _fobPos = getPosATL _vehicle;
		private _minFobDist = 1000;
		private _minSectorDist = KPLIB_range_sectorCapture + KPLIB_range_fob;
		private _nearestFobDist = if (([] call KPLIB_fnc_fob_getFobs) isEqualTo []) then [{99999}, {selectMin (([] call KPLIB_fnc_fob_getFobs) apply {_fobPos distance2D _x})}];
		private _nearestSectorDist = if (KPLIB_sectors_all isEqualTo []) then [{99999}, {selectMin (KPLIB_sectors_all apply {_fobPos distance2D (markerPos _x)})}];

		private _error = switch (true) do {
			case (isNull _fobBox): {[]};
			case (count ([] call KPLIB_fnc_fob_getFobs) >= KPLIB_param_maxFobs): {["STR_HINT_FOBS_EXCEEDED", [KPLIB_param_maxFobs]]};
			case (_nearestFobDist < _minFobDist): {["STR_FOB_BUILDING_IMPOSSIBLE", [floor _minFobDist, floor _nearestFobDist]]};
			case (_nearestSectorDist < _minSectorDist): {["STR_FOB_BUILDING_IMPOSSIBLE_SECTOR", [floor _minSectorDist, floor _nearestSectorDist]]};
			default {nil};
		};

		if (!isNil "_error") exitWith {
			deleteVehicle _vehicle;
			FOB_build_in_progress = false;
			publicVariable "FOB_build_in_progress";

			if (_error isNotEqualTo []) then {
				["KPLIB_core_event_hintRequested", _error, _player] call CBA_fnc_targetEvent;
			};
		};

		deleteVehicle _fobBox;
		[_fobPos, false] call KPLIB_fnc_fob_create;

		FOB_build_in_progress = false;
		publicVariable "FOB_build_in_progress";
	}] call CBA_fnc_addEventHandler;
};

if (hasInterface) then {
	["KPLIB_build_event_itemsSkipped", {
		params [["_skipped", 0, [0]]];

		[format [localize "STR_BUILD_ITEMS_SKIPPED", _skipped]] call CBA_fnc_notify;
	}] call CBA_fnc_addEventHandler;

	["KPLIB_build_event_editsSkipped", {
		params [["_skipped", 0, [0]]];

		[format [localize "STR_BUILD_EDITS_SKIPPED", _skipped]] call CBA_fnc_notify;
	}] call CBA_fnc_addEventHandler;

	["KPLIB_build_event_objectPlaced", {
		GVAR(buildCart) pushBack (_this);

		private _display = GVAR(display);
		private _buildCartList = _display displayCtrl BUILD_CART_IDC;

		// Repopulate the list
		private _className = _this getVariable ["KPLIB_build_className", typeOf _this];

		([_className] call KPLIB_fnc_build_getItemDetails) params ["_displayName", "_iconPath"];
		(_this getVariable ["KPLIB_buildPrice", [0, 0, 0]]) params ["_supplyCost", "_ammoCost", "_fuelCost"];

		private _rowIndex = _buildCartList lnbAddRow [_displayName, str _supplyCost, str _ammoCost, str _fuelCost];
		
		if(_iconPath isNotEqualTo "") then {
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

	["KPLIB_build_event_fobBuildRequested", {
		["KPLIB_build_event_ended", {
			[_thisType, _thisId] call CBA_fnc_removeEventHandler;

			if (!_this) then {
				FOB_build_in_progress = false;
				publicVariable "FOB_build_in_progress";
			};
		}] call CBA_fnc_addEventHandlerArgs;

		[
			KPLIB_b_fobBuilding,
			getPosATL player,
			KPLIB_range_fob,
			"KPLIB_build_event_fobCreated",
			_this
		] call KPLIB_fnc_build_beginSingle;
	}] call CBA_fnc_addEventHandler;

	["KPLIB_build_event_sectorStorageRequested", {
		[
			KPLIB_b_smallStorage,
			_this,
			KPLIB_range_fob,
			"KPLIB_build_event_sectorStorageCreated"
		] call KPLIB_fnc_build_beginSingle;
	}] call CBA_fnc_addEventHandler;

	["KPLIB_core_event_playerReady", {
		params ["_player"];

		_player addEventHandler ["Killed", {
			if (KPLIB_isBuilding) then {
				[] call KPLIB_fnc_build_end;
			};
		}];
	}] call CBA_fnc_addEventHandler;
};

KPLIB_isBuilding = false;