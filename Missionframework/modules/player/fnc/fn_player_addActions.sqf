/*
    File: fn_player_addActions.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2020-04-13
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds Liberation player actions to the given player.

    Parameter(s):
        _player - Player to add the actions to [OBJECT, defaults to player]

    Returns:
        Nothing
*/

params [
    ["_player", player, [objNull]]
];

if !(isPlayer _player) exitWith {};

if (isNil "KPLIB_resources_global") then {KPLIB_resources_global = false;};

[
    _player,
    "howToPlay",
    localize "STR_TUTO_ACTION",
    {[] call KPLIB_fnc_player_openHowToPlay;},
    "
        alive _originalTarget
        && {_originalTarget getVariable ['KPLIB_isNearStart', false]}
    ",
    -700,
    "deploy",
    "#80FF80",
    "",
    [],
    false
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "halo",
    localize "STR_HALO_ACTION",
    {[] call KPLIB_fnc_player_openHalo;},
    "
        KPLIB_param_halo > 0
        && {isNull (objectParent _originalTarget)}
        && {alive _originalTarget}
        && {
            _originalTarget getVariable ['KPLIB_fobDist', 99999] < 20
            || {_originalTarget getVariable ['KPLIB_isNearStart', false]}
        }
    ",
    -710,
    "deploy",
    "#80FF80",
    "\a3\ui_f\data\igui\cfg\simpletasks\types\land_ca.paa",
    [],
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "redeploy",
    localize "STR_DEPLOY_ACTION",
    {[] call KPLIB_fnc_player_requestRedeploy;},
    "
        isNull (objectParent _originalTarget)
        && {alive _originalTarget}
        && {
            _originalTarget getVariable ['KPLIB_fobDist', 99999] < 20
            || {_originalTarget getVariable ['KPLIB_isNearMobRespawn', false]}
            || {_originalTarget getVariable ['KPLIB_isNearStart', false]}
        }
    ",
    -720,
    "deploy",
    "#80FF80",
    "\a3\ui_f\data\igui\cfg\simpletasks\types\run_ca.paa",
    [],
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "squad",
    localize "STR_SQUAD_MANAGEMENT_ACTION",
    {[] call KPLIB_fnc_player_openSquad;},
    "
        isNull (objectParent _originalTarget)
        && {alive _originalTarget}
        && {!((units group _originalTarget) isEqualTo [_originalTarget])}
        && {(leader group _originalTarget) isEqualTo _originalTarget}
    ",
    -730,
    "deploy",
    "#80FF80",
    "\a3\Ui_F_Curator\Data\Displays\RscDisplayCurator\modeGroups_ca.paa",
    [],
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "arsenal",
    localize "STR_ARSENAL_ACTION",
    {[] call KPLIB_fnc_player_openArsenal;},
    "
        isNull (objectParent _originalTarget)
        && {alive _originalTarget}
        && {
            _originalTarget getVariable ['KPLIB_fobDist', 99999] < 20
            || {_originalTarget getVariable ['KPLIB_isNearArsenal', false]}
            || {_originalTarget getVariable ['KPLIB_isNearMobRespawn', false]}
            || {_originalTarget getVariable ['KPLIB_isNearStart', false]}
        }
    ",
    -740,
    "deploy",
    "#FFFF00",
    "\a3\ui_f\data\igui\cfg\actions\gear_ca.paa",
    [],
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "build",
    localize "STR_BUILD_ACTION",
    {[] call KPLIB_fnc_build_begin},
    "
        isNull (objectParent _originalTarget)
        && {alive _originalTarget}
        && {_originalTarget getVariable ['KPLIB_fobDist', 99999] < (KPLIB_range_fob * 0.8)}
        && {
            _originalTarget getVariable ['KPLIB_hasDirectAccess', false]
            || {[3] call KPLIB_fnc_command_hasPermission}
        }
    ",
    -750,
    "base",
    "#FFFF00",
    "\a3\ui_f\data\igui\cfg\simpletasks\types\repair_ca.paa",
    [],
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "buildSectorStorage",
    localize "STR_SECSTORAGEBUILD_ACTION",
    {_this call KPLIB_fnc_build_requestSectorBuild;},
    "
        !(_originalTarget getVariable ['KPLIB_nearProd', []] isEqualTo [])
        && {isNull (objectParent _originalTarget)}
        && {alive _originalTarget}
        && {
            _originalTarget getVariable ['KPLIB_hasDirectAccess', false]
            || {[3] call KPLIB_fnc_command_hasPermission}
        }
        && {(_originalTarget getVariable ['KPLIB_nearProd', []] select 3) isEqualTo []}
    ",
    -770,
    "base",
    "#FFFF00",
    "",
    [KPLIB_b_smallStorage],
    false
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "buildSupplyFacility",
    localize "STR_SECSUPPLYBUILD_ACTION",
    {_this call KPLIB_fnc_build_requestSectorBuild;},
    "
        !(_originalTarget getVariable ['KPLIB_nearProd', []] isEqualTo [])
        && {isNull (objectParent _originalTarget)}
        && {alive _originalTarget}
        && {
            _originalTarget getVariable ['KPLIB_hasDirectAccess', false]
            || {[3] call KPLIB_fnc_command_hasPermission}
        }
        && {!((_originalTarget getVariable ['KPLIB_nearProd', []] select 3) isEqualTo [])}
        && {!((_originalTarget getVariable ['KPLIB_nearProd', []]) select 4)}
    ",
    -780,
    "base",
    "#FFFF00",
    "",
    ["supply"],
    false
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "buildAmmoFacility",
    localize "STR_SECAMMOBUILD_ACTION",
    {_this call KPLIB_fnc_build_requestSectorBuild;},
    "
        !(_originalTarget getVariable ['KPLIB_nearProd', []] isEqualTo [])
        && {isNull (objectParent _originalTarget)}
        && {alive _originalTarget}
        && {
            _originalTarget getVariable ['KPLIB_hasDirectAccess', false]
            || {[3] call KPLIB_fnc_command_hasPermission}
        }
        && {!((_originalTarget getVariable ['KPLIB_nearProd', []] select 3) isEqualTo [])}
        && {!((_originalTarget getVariable ['KPLIB_nearProd', []]) select 5)}
    ",
    -790,
    "base",
    "#FFFF00",
    "",
    ["ammo"],
    false
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "buildFuelFacility",
    localize "STR_SECFUELBUILD_ACTION",
    {_this call KPLIB_fnc_build_requestSectorBuild;},
    "
        !(_originalTarget getVariable ['KPLIB_nearProd', []] isEqualTo [])
        && {isNull (objectParent _originalTarget)}
        && {alive _originalTarget}
        && {
            _originalTarget getVariable ['KPLIB_hasDirectAccess', false]
            || {[3] call KPLIB_fnc_command_hasPermission}
        }
        && {!((_originalTarget getVariable ['KPLIB_nearProd', []] select 3) isEqualTo [])}
        && {!((_originalTarget getVariable ['KPLIB_nearProd', []]) select 6)}
    ",
    -800,
    "base",
    "#FFFF00",
    "",
    ["fuel"],
    false
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "toggleGlobalResources",
    localize "STR_RESOURCE_GLOBAL_ACTION",
    {KPLIB_resources_global = !KPLIB_resources_global},
    "
        alive _originalTarget
        && {_originalTarget getVariable ['KPLIB_fobDist', 99999] < (KPLIB_range_fob * 0.8)}
    ",
    -810,
    "base",
    "#FFFF00",
    "",
    [],
    false
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "production",
    localize "STR_PRODUCTION_ACTION",
    {[] call KPLIB_fnc_resources_openProduction;},
    "
        _originalTarget getVariable ['KPLIB_hasDirectAccess', false]
        && {isNull (objectParent _originalTarget)}
        && {alive _originalTarget}
        && {!(([] call KPLIB_fnc_resources_getProduction) isEqualTo [])}
        && {
            _originalTarget getVariable ['KPLIB_fobDist', 99999] < (KPLIB_range_fob * 0.8)
            || {!(_originalTarget getVariable ['KPLIB_nearProd', []] isEqualTo [])}
        }
    ",
    -820,
    "command",
    "#FF8000",
    "",
    [],
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "convoys",
    localize "STR_LOGISTIC_ACTION",
    {[] call KPLIB_fnc_logistics_openConvoys;},
    "
        KPLIB_param_logistic
        && {_originalTarget getVariable ['KPLIB_hasDirectAccess', false]}
        && {isNull (objectParent _originalTarget)}
        && {alive _originalTarget}
        && {_originalTarget getVariable ['KPLIB_fobDist', 99999] < (KPLIB_range_fob * 0.8)}
        && {!(
            ([] call KPLIB_fnc_fob_getFobs) isEqualTo []
            || ([] call KPLIB_fnc_resources_getProduction) isEqualTo []
        )}
    ",
    -830,
    "command",
    "#FF8000",
    "",
    [],
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "permissions",
    localize "STR_COMMANDER_ACTION",
    {[] call KPLIB_fnc_command_openPermissions;},
    "
        KPLIB_param_permissions
        && {_originalTarget getVariable ['KPLIB_hasDirectAccess', false]}
        && {alive _originalTarget}
    ",
    -840,
    "command",
    "#FF8000",
    "\a3\Ui_F_Curator\Data\Displays\RscDisplayCurator\modeGroups_ca.paa",
    [],
    true
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "reassignZeus",
    localize "STR_REASSIGN_ZEUS",
    {[] call KPLIB_fnc_command_requestZeus},
    "
        alive _originalTarget
        && {_originalTarget isEqualTo ([] call KPLIB_fnc_command_getCommander)}
        && {isNull (_originalTarget getVariable ['KPLIB_ownedZeusModule', objNull])}
    ",
    -870,
    "command",
    "#FF0000",
    "",
    [],
    false
] call KPLIB_fnc_core_addPlayerAction;

[
    _player,
    "clearance",
    localize "STR_CLEARANCE_ACTION",
    {[player getVariable ["KPLIB_fobPos", [0, 0, 0]], KPLIB_range_fob * 0.9] call KPLIB_fnc_fob_confirmClearance;},
    "
        _originalTarget getVariable ['KPLIB_hasDirectAccess', false]
        && {isNull (objectParent _originalTarget)}
        && {alive _originalTarget}
        && {_originalTarget getVariable ['KPLIB_fobDist', 99999] < (KPLIB_range_fob * 0.8)}
    ",
    -850,
    "base",
    "#FFFF00",
    "",
    [],
    false
] call KPLIB_fnc_core_addPlayerAction;
