[] call compile preprocessFileLineNumbers "scripts\client\misc\init_markers.sqf";
[] call KPLIB_fnc_initArsenal;

write_credit_line = compile preprocessFileLineNumbers "scripts\client\ui\write_credit_line.sqf";

execVM "scripts\client\actions\intel_manager.sqf";
if (KPLIB_param_mapMarkers) then {execVM "scripts\client\markers\empty_vehicles_marker.sqf";};
execVM "scripts\client\markers\fob_markers.sqf";
if (!KPLIB_param_highCommand && KPLIB_param_mapMarkers) then {execVM "scripts\client\markers\group_icons.sqf";};
execVM "scripts\client\markers\hostile_groups.sqf";
if (KPLIB_param_mapMarkers) then {execVM "scripts\client\markers\huron_marker.sqf";} else {deleteMarkerLocal "huronmarker"};
execVM "scripts\client\misc\broadcast_squad_colors.sqf";
execVM "scripts\client\misc\secondary_jip.sqf";
execVM "scripts\client\ui\ui_manager.sqf";
["KPLIB_core_event_playerReady", [player]] call CBA_fnc_localEvent;
["KPLIB_core_event_playerSpawned", [player, objNull]] call CBA_fnc_localEvent;
player addEventHandler ["Respawn", {
    ["KPLIB_core_event_playerSpawned", _this] call CBA_fnc_localEvent;
}];
["KPLIB_campaign_event_ended", {
    params ["_stats"];

    _stats spawn remote_call_endgame;
}] call CBA_fnc_addEventHandler;

