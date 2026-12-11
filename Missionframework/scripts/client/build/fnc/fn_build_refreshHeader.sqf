/*
    File: fn_build_refreshHeader.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        Updates the resources header with what remains after the build cart is paid for.
    
    Parameter(s):
        None
    
    Returns:
        Nothing
*/

#include "..\ui\defines.hpp"
#include "defines.hpp"

private _display = GVAR(display);
if (isNull _display) exitWith {};

([GVAR(buildPosition)] call KPLIB_fnc_getFobResources) params ["", "_supplies", "_ammo", "_fuel"];
([] call KPLIB_fnc_build_getCartTotals) params ["_cartSupplies", "_cartAmmo", "_cartFuel", "_cartUnits", "", "_cartHelis", "_cartPlanes"];

(_display displayCtrl BUILD_HEADER_RESOURCES) ctrlSetStructuredText formatText [
	"%1%2 - %3%4 - %5%6 | %7/%8 %9 %10/%11 %12 %13/%14 %15",
	image "res\ui_manpo.paa",
	_supplies - _cartSupplies,
	image "res\ui_ammo.paa",
	_ammo - _cartAmmo,
	image "res\ui_fuel.paa",
	_fuel - _cartFuel,
	unitcap + _cartUnits,
	([] call KPLIB_fnc_getLocalCap),
	image "\a3\Ui_F_Curator\Data\Displays\RscDisplayCurator\modeGroups_ca.paa",
	KPLIB_heli_count + _cartHelis,
	KPLIB_heli_slots,
	image "\A3\air_f_beta\Heli_Transport_01\Data\UI\Map_Heli_Transport_01_base_CA.paa",
	KPLIB_plane_count + _cartPlanes,
	KPLIB_plane_slots,
	image "\A3\Air_F_EPC\Plane_CAS_01\Data\UI\Map_Plane_CAS_01_CA.paa"
];
