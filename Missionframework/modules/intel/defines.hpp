/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shared macros and constants of the intel module.
*/

#define SVAR(var, val) (KPLIB_intelLogic set [#var, val])
#define GVAR(var) (KPLIB_intelLogic get #var)
#define PSVAR(var, val) (missionNamespace setVariable ["KPLIB_intel_" + #var, val, true])
#define PGVAR(var, default) (missionNamespace getVariable ["KPLIB_intel_" + #var, default])

#define NEVER -99999
#define PERMISSION_MISC 5

#define ACTION_RANGE 5
#define ACTION_CACHE_TIME 1
#define DOCUMENT_YIELD 8
#define SECTOR_INTEL_RANGE 150
#define SECTOR_INTEL_DELAY 0.05
#define SECTOR_INTEL_MIN 2
#define SECTOR_INTEL_RANDOM 3
#define SECTOR_INTEL_POSITIONS_PER_ITEM 4

#define PRISONER_INTERVAL 5
#define PRISONER_FOB_RANGE 30
#define PRISONER_GUARD_RANGE 100
#define PRISONER_SETTLE_DELAY 10
#define PRISONER_CLEANUP_DELAY 600
#define PRISONER_YIELD 6
#define PRISONER_MILITIA_YIELD 3
#define PRISONER_ESCAPE_RANGE 5000

#define MISSION_NONE -1
#define MISSION_FOB_HUNT 0
#define MISSION_CONVOY 1
#define MISSION_RESCUE 2
#define MISSION_SPAWN_MIN_DISTANCE 2000
#define MISSION_SPAWN_MAX_DISTANCE 999999
#define MISSION_MARKER "KPLIB_intel_mission"
#define MISSION_ZONE_MARKER "KPLIB_intel_missionZone"
#define MISSION_ZONE_SIZE 1500
#define MISSION_MARKER_OFFSET 800
#define MISSION_SAVE_DELAY 1
#define MISSION_NAMES ["STR_SECONDARY_MISSION0", "STR_SECONDARY_MISSION1", "STR_SECONDARY_MISSION2"]
#define MISSION_BRIEFINGS ["STR_SECONDARY_BRIEFING0", "STR_SECONDARY_BRIEFING1", "STR_SECONDARY_BRIEFING2"]
#define MISSION_IMAGES ["res\secondary\fob_hunting.jpg", "res\secondary\convoy_hijack.jpg", "res\secondary\sar.jpg"]

#define MISSIONS_IDD 6842
#define MISSIONS_IDC_LIST 101
#define MISSIONS_IDC_BRIEFING 102
#define MISSIONS_IDC_START 103
#define MISSIONS_IDC_IMAGE 106
#define MISSIONS_IDC_INTEL 107
#define MISSIONS_UPDATE_INTERVAL 0.5

#define FOB_HUNT_TEMPLATE "modules\intel\data\fobTemplates\%1\template%2.sqf"
#define FOB_HUNT_CLEARANCE 50
#define FOB_HUNT_DEFENDERS 15
#define FOB_HUNT_SENTRIES_MIN 3
#define FOB_HUNT_SENTRIES_RANDOM 4
#define FOB_HUNT_PROTECTION_TIME 2
#define FOB_HUNT_END_DELAY 4

#define CONVOY_INTERVAL 5
#define CONVOY_DAMAGE_ALERT 0.3
#define CONVOY_END_DELAY 20
#define CONVOY_READINESS_FACTOR 0.85
#define CONVOY_CRATE_LOAD_RADIUS 50

#define RESCUE_INTERVAL 5
#define RESCUE_FOB_RANGE 50
#define RESCUE_END_DELAY 5
#define RESCUE_INTEL_PER_PILOT 10
#define RESCUE_PATROL_SIZE 40
#define RESCUE_VEHICLE_CHANCES [75, 50, 15]
#define RESCUE_LIGHT_VEHICLE_READINESS 50
