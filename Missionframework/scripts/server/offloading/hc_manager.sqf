add_civ_waypoints = compile preprocessFileLineNumbers "scripts\server\ai\add_civ_waypoints.sqf";
prisonner_ai = compile preprocessFileLineNumbers "scripts\server\ai\prisonner_ai.sqf";

ied_manager = compile preprocessFileLineNumbers "scripts\server\sector\ied_manager.sqf";
manage_asymIED = compile preprocessFileLineNumbers "scripts\server\asymmetric\ied\manage_asymIED.sqf";
sector_guerilla = compile preprocessFileLineNumbers "scripts\server\asymmetric\random\sector_guerilla.sqf";
asym_sector_ambush = compile preprocessFileLineNumbers "scripts\server\asymmetric\random\asym_sector_ambush.sqf";
civinfo_task = compile preprocessFileLineNumbers "scripts\server\civinformant\tasks\civinfo_task.sqf";

[] call KPLIB_fnc_core_initFpsMarker;
