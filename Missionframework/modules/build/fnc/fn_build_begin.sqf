/*
    File: fn_build_Begin.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-31
    Last Update: 2026-12-11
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
	["_pos", player getVariable ["KPLIB_fobPos", position player], [[]]],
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

		private _controlsGroup = ctrlParentControlsGRoup _control;
		private _buildSectorInformation = _controlsGroup controlsGroupCtrl BUILD_PANEL_LEFT_SECTOR_INFORMATION;
		_buildSectorInformation ctrlSetStructuredText parseText "";

		// If item is linked to a sector, set the text based on whether it's locked or unlocked.
		([_rowData select 0] call KPLIB_fnc_build_isSectorLocked) params ["_sector", "_isSectorLocked"];
		private _isLinkedToSector = (_sector isNotEqualTo "");
		if (_isLinkedToSector) then {
			private _linkColour = if(!_isSectorLocked) then [{"#0040e0"}, {"#e00000"}];
			private _linkText = localize (if(!_isSectorLocked) then [{"STR_VEHICLE_UNLOCKED"}, {"STR_VEHICLE_LOCKED"}]);
			
			_buildSectorInformation ctrlSetStructuredText parseText (format["<t color='%1' align='center'>%2<br/>%3</t>", _linkColour, _linkText, markerText _sector]);
		};

		private _canBuild = _rowData call KPLIB_fnc_build_canBuildItem;
		if (!_canBuild) exitWith {};
		
		private _object = _rowData call KPLIB_fnc_build_createObject;
		SVAR(cursorObject, vehicle _object);
		SVAR(isBuilding, true);
		
		ctrlSetFocus (GVAR(display) displayCtrl BUILD_PANEL_LEFT_HEADER);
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