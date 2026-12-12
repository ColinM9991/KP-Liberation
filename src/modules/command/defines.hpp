/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Macros and constants of the command module.
*/

#include "..\core\ui\style.hpp"

#define SVAR(var, val) (KPLIB_commandLogic setVariable [#var, val])
#define GVAR(var) (KPLIB_commandLogic getVariable #var)
#define PSVAR(var, val) (KPLIB_commandLogic setVariable [#var, val, true])
#define PGVAR(var, default) (KPLIB_commandLogic getVariable [#var, default])

#define PERMISSION_UID 0
#define PERMISSION_NAME 1
#define PERMISSION_FLAGS 2
#define PERMISSION_DEFAULT_UID "Default"
#define PERMISSION_LEGACY_KEYS ["light", "armored", "air", "construction", "recycling", "misc"]
#define PERMISSION_EXPORT_KEY "KPLIB_command_permissionsExport"
#define PERMISSION_WARNING_INTERVAL 5
#define WHITELIST_CHECK_DELAY 2

#define VEHICLE_PERMISSIONS [["Car", "light", "STR_PERMISSION_NO_LIGHT"], ["Tank", "armored", "STR_PERMISSION_NO_ARMOR"], ["Air", "air", "STR_PERMISSION_NO_AIR"]]

#define ZEUS_SYNC_INTERVAL 10
#define ZEUS_REQUEST_DELAY 5
#define ZEUS_MODULE_POSITION [-7580, -7580, 0]
#define ZEUS_COEF_BLOCKED -1e8
#define ZEUS_SUPPORT_HQ_NAME "BIS_SUPP_HQ_"
#define ZEUS_LIMITED_RADIUS 1000
#define ZEUS_LIMITED_CEILING 250

#define HIGHCOMMAND_INTERVAL 5
#define HIGHCOMMAND_START_DELAY 5
#define MARTA_COLOR_WEST [0, 0.3, 0.6, 1]
#define MARTA_COLOR_EAST [0.5, 0, 0, 1]

#define PERMISSIONS_IDD 5118
#define PERMISSIONS_GROUP_IDC 9969
#define PERMISSIONS_ONLINE_IDC 9970
#define PERMISSIONS_SEARCH_IDC 9971
#define PERMISSIONS_HEADER_IDC 9973
#define PERMISSIONS_GRID_W (pixelW * pixelGrid * 0.5)
#define PERMISSIONS_GRID_H (pixelH * pixelGrid * 0.5)
#define PERMISSIONS_ROW_HEIGHT (6 * PERMISSIONS_GRID_H)
#define PERMISSIONS_NAME_WIDTH (52 * PERMISSIONS_GRID_W)
#define PERMISSIONS_COLUMN_WIDTH (16 * PERMISSIONS_GRID_W)
#define PERMISSIONS_ROW_WIDTH (176 * PERMISSIONS_GRID_W)
#define PERMISSIONS_CHECK_WIDTH (5 * PERMISSIONS_GRID_W)
#define PERMISSIONS_CHECK_HEIGHT (5 * PERMISSIONS_GRID_H)
#define PERMISSIONS_CHECK_OFFSET_X (5.5 * PERMISSIONS_GRID_W)
#define PERMISSIONS_CHECK_OFFSET_Y (0.5 * PERMISSIONS_GRID_H)
#define PERMISSIONS_BUTTON_WIDTH (11 * PERMISSIONS_GRID_W)
#define PERMISSIONS_BUTTON_ALL_X (151 * PERMISSIONS_GRID_W)
#define PERMISSIONS_BUTTON_NONE_X (163 * PERMISSIONS_GRID_W)
#define PERMISSIONS_FONT_HEIGHT (4.32 * PERMISSIONS_GRID_H)
#define PERMISSIONS_FONT_SMALL (3.6 * PERMISSIONS_GRID_H)
#define PERMISSIONS_COLOR_STRIPE [1, 1, 1, 0.03]
#define PERMISSIONS_COLOR_LINK [1, 1, 1, 0.6]
#define SUPPORT_MODULE_START_DELAY 5
