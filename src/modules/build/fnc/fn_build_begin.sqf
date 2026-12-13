/*
    File: fn_build_Begin.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-31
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

params [
	["_pos", player getVariable ["KPLIB_fobPos", getPosATL player], [[]]],
	["_radius", KPLIB_range_fob, [0]]
];

private _displayLoadedEventId = ["KPLIB_build_event_displayLoaded", {
	private _display = _this;

	private _buildCategoriesCombo = _display displayCtrl BUILD_CATEGORY_IDC;
	private _buildItemsList = _display displayCtrl BUILD_LIST_IDC;

	_buildItemsList ctrlAddEventHandler ["LBSelChanged", {
		params [
			["_control", nil, [controlNull]],
			["_selectedIndex", -1, [-1]]
		];

		if (_selectedIndex isEqualTo -1) exitWith {};

		private _rowData = _control lnbData [_selectedIndex, 0];
		if (_rowData isEqualTo "") exitWith {};
		_rowData = parseSimpleArray _rowData;

		if (GVAR(isBuilding)) then {
			deleteVehicle GVAR(cursorObject);
			SVAR(cursorObject, objNull);
			SVAR(isBuilding, false);
		};

		private _controlsGroup = ctrlParentControlsGroup _control;
		private _className = _rowData select 0;
		private _info = switch (true) do {
			case (_className isEqualType []): {format [localize "STR_BUILD_UNITS", count _className]};
			case (_className isKindOf "Man"): {""};
			default {
				private _seats = [_className, true] call BIS_fnc_crewCount;
				["", format [localize "STR_BUILD_SEATS", _seats]] select (_seats > 0)
			};
		};

		(_controlsGroup controlsGroupCtrl BUILD_PANEL_LEFT_DETAIL_NAME) ctrlSetText (_control lnbText [_selectedIndex, 0]);
		(_controlsGroup controlsGroupCtrl BUILD_PANEL_LEFT_DETAIL_INFO) ctrlSetText _info;

		private _lines = [localize format ["STR_BUILD%1", lbCurSel (_controlsGroup controlsGroupCtrl BUILD_CATEGORY_IDC)]];

		([_className] call KPLIB_fnc_build_isSectorLocked) params ["_sector", "_isSectorLocked"];
		if (_sector isNotEqualTo "") then {
			_lines pushBack format [
				"<t color='%1'>%2 %3</t>",
				["#4f9eff", "#eb5c4d"] select _isSectorLocked,
				localize (["STR_VEHICLE_UNLOCKED", "STR_VEHICLE_LOCKED"] select _isSectorLocked),
				markerText _sector
			];
		};

		private _blockReason = _rowData call KPLIB_fnc_build_getBlockReason;
		if (_blockReason isNotEqualTo "" && {_blockReason isNotEqualTo "STR_VEHICLE_LOCKED"}) then {
			_lines pushBack format ["<t color='#eb5c4d'>%1</t>", localize _blockReason];
		};

		(_controlsGroup controlsGroupCtrl BUILD_PANEL_LEFT_SECTOR_INFORMATION) ctrlSetStructuredText parseText format ["<t color='#99ffffff'>%1</t>", _lines joinString "<br/>"];

		if (_blockReason isNotEqualTo "") exitWith {};

		private _object = _rowData call KPLIB_fnc_build_createObject;
		SVAR(cursorObject, vehicle _object);
		SVAR(isBuilding, true);
		
		ctrlSetFocus (GVAR(display) displayCtrl BUILD_PANEL_LEFT_HEADER);
	}];

	(_display displayCtrl BUILD_CART_IDC) ctrlAddEventHandler ["LBSelChanged", {
		params [
			["_control", nil, [controlNull]],
			["_selectedIndex", -1, [-1]]
		];

		private _object = [GVAR(buildCart), _selectedIndex, objNull] call KPLIB_fnc_core_selectOrDefault;
		if (isNull _object) exitWith {};

		if (GVAR(isBuilding)) then {
			deleteVehicle GVAR(cursorObject);
			SVAR(isBuilding, false);
		};

		(GVAR(display) displayCtrl BUILD_EDIT_IDC) lnbSetCurSelRow -1;
		SVAR(cursorObject, _object);
		ctrlSetFocus (GVAR(display) displayCtrl BUILD_PANEL_RIGHT_HEADER);
	}];

	(_display displayCtrl BUILD_EDIT_IDC) ctrlAddEventHandler ["LBSelChanged", {
		params [
			["_control", nil, [controlNull]],
			["_selectedIndex", -1, [-1]]
		];

		private _object = [GVAR(editCart), _selectedIndex, objNull] call KPLIB_fnc_core_selectOrDefault;
		if (isNull _object) exitWith {};

		if (GVAR(isBuilding)) then {
			deleteVehicle GVAR(cursorObject);
			SVAR(isBuilding, false);
		};

		(GVAR(display) displayCtrl BUILD_CART_IDC) lnbSetCurSelRow -1;
		SVAR(cursorObject, _object);
		ctrlSetFocus (GVAR(display) displayCtrl BUILD_PANEL_RIGHT_HEADER);
	}];

	_buildCategoriesCombo ctrlAddEventHandler ["LBSelChanged", {
		params [
			["_control", nil, [controlNull]],
			["_selectedIndex", -1, [-1]]
		];

		if (_selectedIndex isEqualTo -1) exitWith{};

		private _display = GVAR(display);
		private _buildDialogItemsList = _display displayCtrl BUILD_LIST_IDC;

		// Repopulate the list
		[] call KPLIB_fnc_build_refreshBuildList;
	}];

	{
		_buildCategoriesCombo lbAdd (localize format["STR_BUILD%1", _forEachIndex]);
		_buildCategoriesCombo lbSetCurSel 0;
	} forEach KPLIB_buildList;
    
	[] call KPLIB_fnc_build_refreshHeader;
}] call CBA_fnc_addEventHandler;

["KPLIB_build_event_ended", {
	[_thisType, _thisId] call CBA_fnc_removeEventHandler;
    ["KPLIB_build_event_displayLoaded", _thisArgs] call CBA_fnc_removeEventHandler;
}, _displayLoadedEventId] call CBA_fnc_addEventHandlerArgs;

[_pos, _radius] call KPLIB_fnc_build_beginCore;

private _editable = (nearestObjects [_pos, [], _radius, true]) select {
	(_x inArea [_pos, _radius, _radius]) && {[_x] call KPLIB_fnc_build_isEditable}
};
SVAR(editableObjects, _editable);