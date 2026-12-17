/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shared macros and constants of the intel module.
*/

#include "..\core\ui\style.hpp"

#define SVAR(var, val) (KPLIB_intelLogic set [#var, val])
#define GVAR(var) (KPLIB_intelLogic get #var)
#define PSVAR(var, val) (missionNamespace setVariable ["KPLIB_intel_" + #var, val, true])
#define PGVAR(var, default) (missionNamespace getVariable ["KPLIB_intel_" + #var, default])

#define NEVER -99999
#define PERMISSION_MISC "misc"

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

#define MISSION_NONE ""
#define MISSION_FOB_HUNT "fobHunt"
#define MISSION_CONVOY "convoyHijack"
#define MISSION_RESCUE "rescue"
#define MISSION_COURIER "courier"
#define MISSION_ROADBLOCK "roadblock"
#define ROUTE_MIN_DISTANCE 3000
#define ROUTE_ARRIVAL_RANGE 200
#define MISSION_SPAWN_MIN_DISTANCE 2000
#define MISSION_SPAWN_MAX_DISTANCE 999999
#define MISSION_MARKER "KPLIB_intel_mission"
#define MISSION_ZONE_MARKER "KPLIB_intel_missionZone"
#define MISSION_ZONE_SIZE 1500
#define MISSION_MARKER_OFFSET 800
#define MISSION_SAVE_DELAY 1
#define MISSION_MAX_RUNNING 3
#define MISSION_RUNNING_COLOR [1, 0.75, 0.3, 1]
#define OFFER_DURATION 1200

#define WARNING_OPERATIONS [["raid", "STR_INTEL_WARNING_RAID"], ["airStrike", "STR_INTEL_WARNING_AIRSTRIKE"], ["fortify", "STR_INTEL_WARNING_FORTIFY"], ["installation", "STR_INTEL_WARNING_INSTALLATION"]]
#define WARNING_MARKER_PREFIX "KPLIB_intel_warning_"
#define WARNING_SECTOR_RANGE 10000
#define DEFENCE_CHECK_DELAY 1200
#define DEFENCE_RADIUS 200
#define DEFENCE_INTEL 5

#define INSTALLATION_MARKER_PREFIX "KPLIB_intel_installation_"
#define INSTALLATION_MARKER_TYPE "o_installation"
#define INSTALLATION_MARKER_OFFSET 150
#define INSTALLATION_INTEL 15

#define MISSIONS_IDD 6842
#define MISSIONS_IDC_LIST 101
#define MISSIONS_IDC_BRIEFING 102
#define MISSIONS_IDC_START 103
#define MISSIONS_IDC_IMAGE 106
#define MISSIONS_IDC_INTEL 107
#define MISSIONS_IDC_TITLE 105
#define MISSIONS_IDC_COST 108
#define MISSIONS_IDC_REWARD 109
#define MISSIONS_UPDATE_INTERVAL 0.5

#define FOB_HUNT_TEMPLATE "modules\intel\data\fobTemplates\%1\template%2.sqf"
#define FOB_HUNT_CLEARANCE 50
#define FOB_HUNT_DEFENDERS 15
#define FOB_HUNT_SENTRIES_MIN 3
#define FOB_HUNT_SENTRIES_RANDOM 4
#define FOB_HUNT_PROTECTION_TIME 2
#define FOB_HUNT_END_DELAY 4

#define CONVOY_INTERVAL 5
#define CONVOY_END_DELAY 20
#define CONVOY_READINESS_FACTOR 0.85
#define CONVOY_BUDGET_DRAIN 60
#define CONVOY_MARKER "KPLIB_intel_convoy"

#define RESCUE_INTERVAL 5
#define RESCUE_FOB_RANGE 50
#define RESCUE_END_DELAY 5
#define RESCUE_INTEL_PER_PILOT 10
#define RESCUE_PATROL_SIZE 40
#define RESCUE_VEHICLE_CHANCES [75, 50, 15]
#define RESCUE_LIGHT_VEHICLE_READINESS 50

#define OBJECTIVE_INTEL 5

#define IED_CLEAR_INTEL 3

#define COURIER_COST 10
#define COURIER_INTERVAL 5
#define COURIER_INTEL 20
#define COURIER_DOCUMENT_TIME 1800

#define ROADBLOCK_COST 5
#define ROADBLOCK_INTERVAL 5
#define ROADBLOCK_DURATION 1500
#define ROADBLOCK_ROAD_RANGE 300
#define ROADBLOCK_CAR_INTERVAL 90
#define ROADBLOCK_CAR_RANDOM 90
#define ROADBLOCK_CAR_DISTANCE 600
#define ROADBLOCK_MAX_CARS 2
#define ROADBLOCK_PLAYER_RANGE 150
#define ROADBLOCK_STOP_RANGE 20
#define ROADBLOCK_WAIT_TIME 180
#define ROADBLOCK_LEAVE_RANGE 700
#define ROADBLOCK_CARGO ["clean", "clean", "clean", "clean", "clean", "contraband", "contraband", "suspect", "bomber"]
#define ROADBLOCK_CARGO_INTEL [["contraband", 5], ["suspect", 8], ["bomber", 10]]
#define ROADBLOCK_BOMB_DELAY 25
#define ROADBLOCK_BOMB_AMMO "IEDUrbanBig_Remote_Ammo"
#define ROADBLOCK_DETAIN_TIME 120
#define ROADBLOCK_ATTACK_CHANCE 60
#define ROADBLOCK_ATTACK_DISTANCE 400
#define ROADBLOCK_INTEL 15
#define ROADBLOCK_REPUTATION 5
#define ROADBLOCK_SEARCH_RANGE 8
