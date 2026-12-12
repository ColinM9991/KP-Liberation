/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shared macros and constants of the hud module.
*/

#include "ui\defines.hpp"

#define SVAR(var, val) (KPLIB_hudLogic set [#var, val])
#define GVAR(var) (KPLIB_hudLogic get #var)

#define UPDATE_INTERVAL 0.25
#define RESOURCE_TICKS 5
#define SECTOR_TICKS 25
#define TICK_WRAP 1000

#define OVERLAY_LAYER "KPLIB_ui"
#define OVERLAY_CLASS "KPLIB_overlay"
#define OVERLAY_FADE_TIME 1

#define CAPTURE_MARKER "zone_capture"
#define CAPITAL_CAPTURE_RADIUS_FACTOR 1.4
#define CAPTURE_BAR_WIDTH (60 * pixelW * pixelGrid * 0.5)
#define CAPTURE_BAR_COMMIT_TIME 2

#define IDCS_SECTOR [201, 202, 203, 205, 206, 207, 208, 244]
#define IDC_SECTOR_STATE 206
#define IDC_SECTOR_SHARE 207
#define IDC_SECTOR_ENEMIES 208
#define IDC_SECTOR_NAME 205
#define IDC_CAPTURE_BAR 244
#define IDC_ACTIVE_SECTORS 516
#define IDC_ACTIVE_SECTORS_BACKGROUND 517
#define IDC_ACTIVE_SECTORS_TITLE 518
#define IDC_ATTACK_BACKGROUND 401
#define IDC_ATTACK_NAME 402
#define IDC_ATTACK_TIMER 403
#define IDC_ATTACK_EDGE 404

#define FOB_NAME_PREFIX_LENGTH 4
#define READINESS_STEPS [25, 50, 75, 100]
#define READINESS_COLORS [[0.8, 0.8, 0.8, 1], [0.8, 0.8, 0, 1], [0.8, 0.6, 0, 1], [0.8, 0.3, 0, 1], [0.8, 0, 0, 1]]
#define REPUTATION_STEP 25
#define REPUTATION_COLOR_GOOD [0.45, 0.8, 0.35, 1]
#define REPUTATION_COLOR_NEUTRAL [0.8, 0.8, 0.8, 1]
#define REPUTATION_COLOR_BAD [0.85, 0.3, 0.25, 1]
#define SECTOR_COLOR_PLAYER [0.3, 0.6, 1, 1]
#define SECTOR_COLOR_ENEMY [0.9, 0.3, 0.25, 1]
#define SECTOR_SQUARE_PLAYER "#(argb,8,8,3)color(0.3,0.6,1,1)"
#define SECTOR_SQUARE_ENEMY "#(argb,8,8,3)color(0.9,0.3,0.25,1)"
