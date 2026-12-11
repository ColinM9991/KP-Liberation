/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Macros and constants of the command module.
*/

#define SVAR(var, val) (KPLIB_commandLogic setVariable [#var, val])
#define GVAR(var) (KPLIB_commandLogic getVariable #var)
#define PSVAR(var, val) (KPLIB_commandLogic setVariable [#var, val, true])
#define PGVAR(var, default) (KPLIB_commandLogic getVariable [#var, default])

#define PERMISSION_UID 0
#define PERMISSION_NAME 1
#define PERMISSION_FLAGS 2
#define PERMISSION_DEFAULT_UID "Default"
#define PERMISSION_NONE [false, false, false, false, false, false]
#define PERMISSION_ALL [true, true, true, true, true, true]
#define PERMISSION_WARNING_INTERVAL 5
#define WHITELIST_CHECK_DELAY 2

#define VEHICLE_PERMISSIONS [["Car", "STR_PERMISSION_NO_LIGHT"], ["Tank", "STR_PERMISSION_NO_ARMOR"], ["Air", "STR_PERMISSION_NO_AIR"]]

#define ZEUS_SYNC_INTERVAL 10
#define ZEUS_REQUEST_DELAY 5
#define ZEUS_MODULE_POSITION [-7580, -7580, 0]
#define ZEUS_COEF_BLOCKED -1e8
#define ZEUS_SUPPORT_HQ_NAME "BIS_SUPP_HQ_"

#define HIGHCOMMAND_INTERVAL 5
#define HIGHCOMMAND_START_DELAY 5
#define MARTA_COLOR_WEST [0, 0.3, 0.6, 1]
#define MARTA_COLOR_EAST [0.5, 0, 0, 1]

#define PERMISSIONS_IDD 5118
#define PERMISSIONS_GROUP_IDC 9969
#define PERMISSIONS_ROW_HEIGHT (0.025 * safeZoneH)
#define PERMISSIONS_COLUMN_WIDTH (0.072 * safeZoneW)
#define PERMISSIONS_ROW_WIDTH (0.595 * safeZoneW)
#define PERMISSIONS_BUTTON_WIDTH (0.035 * safeZoneW)
#define PERMISSIONS_BUTTON_HEIGHT (0.022 * safeZoneH)
#define PERMISSIONS_BUTTON_OFFSET 0.0025
#define PERMISSIONS_BUTTON_ALL_X (0.505 * safeZoneW)
#define PERMISSIONS_BUTTON_NONE_X (0.545 * safeZoneW)
#define PERMISSIONS_FONT_HEIGHT (0.017 * safeZoneH)
#define PERMISSIONS_COLOR_GRANTED [0, 0.9, 0, 1]
#define PERMISSIONS_COLOR_DENIED [0.9, 0, 0, 1]
#define PERMISSIONS_COLOR_STRIPE [0.75, 1, 0.75, 0.12]
#define PERMISSIONS_FIRST_PLAYER_ROW 2
#define SUPPORT_MODULE_START_DELAY 5
