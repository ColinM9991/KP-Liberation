/*
    File: fn_build_refreshHeader.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        Updates the resources header with what remains after the build cart is paid for.
    
    Parameter(s):
        None
    
    Returns:
        Nothing
*/

#include "..\ui\defines.hpp"
#include "..\defines.hpp"

private _display = GVAR(display);
if (isNull _display) exitWith {};

([GVAR(buildPosition)] call KPLIB_fnc_resources_getFobResources) params ["", "_supplies", "_ammo", "_fuel"];
([] call KPLIB_fnc_build_getCartTotals) params ["_cartSupplies", "_cartAmmo", "_cartFuel", "_cartUnits", "", "_cartHelis", "_cartPlanes"];

private _chip = {
	params ["_icon", "_color", "_text"];
	format ["<img color='%1' image='%2'/> %3", _color, _icon, _text]
};

(_display displayCtrl BUILD_HEADER_RESOURCES) ctrlSetStructuredText parseText ([
	[UI_ICON_SUPPLIES, "#73cc59", (_supplies - _cartSupplies) toFixed 0] call _chip,
	[UI_ICON_AMMO, "#eb5c4d", (_ammo - _cartAmmo) toFixed 0] call _chip,
	[UI_ICON_FUEL, "#f2c740", (_fuel - _cartFuel) toFixed 0] call _chip,
	"<t color='#4dffffff'>|</t>",
	[UI_ICON_UNITS, "#ffffff", format ["%1/%2", ([] call KPLIB_fnc_resources_getUnitCount) + _cartUnits, [] call KPLIB_fnc_resources_getUnitCap]] call _chip,
	[UI_ICON_HELI, "#ffffff", format ["%1/%2", ([] call KPLIB_fnc_resources_getHeliCount) + _cartHelis, [] call KPLIB_fnc_resources_getHeliSlots]] call _chip,
	[UI_ICON_PLANE, "#ffffff", format ["%1/%2", ([] call KPLIB_fnc_resources_getPlaneCount) + _cartPlanes, [] call KPLIB_fnc_resources_getPlaneSlots]] call _chip
] joinString "&#160;&#160;&#160;&#160;");

(_display displayCtrl BUILD_PANEL_LEFT_CONTEXT) ctrlSetText ([GVAR(buildPosition)] call KPLIB_fnc_fob_getLocationName);
(_display displayCtrl BUILD_PANEL_RIGHT_CONTEXT) ctrlSetText format [localize "STR_BUILD_ITEMS", count GVAR(buildCart)];
(_display displayCtrl BUILD_CART_TOTAL_SUPPLIES) ctrlSetText str _cartSupplies;
(_display displayCtrl BUILD_CART_TOTAL_AMMO) ctrlSetText str _cartAmmo;
(_display displayCtrl BUILD_CART_TOTAL_FUEL) ctrlSetText str _cartFuel;
