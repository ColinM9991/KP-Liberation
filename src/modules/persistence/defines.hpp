/*
    File: defines.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        State accessors and constants for the persistence module.
*/

#include "ui\defines.hpp"

#define SVAR(var, val) (KPLIB_persistenceLogic set [#var, val])
#define GVAR(var) (KPLIB_persistenceLogic get #var)

#define SAVE_FORMAT_VERSION 2
#define SAVE_EVENT_DELAY 10
#define SAVE_EVENTS ["KPLIB_campaign_event_sectorCaptured", "KPLIB_campaign_event_sectorLost", "KPLIB_campaign_event_sectorDefended", "KPLIB_fob_event_built", "KPLIB_fob_event_lost", "KPLIB_fob_event_repackaged", "KPLIB_fob_event_defended"]
#define EXPORT_PROFILE_KEY "KPLIB_persistence_export"
#define ADMIN_ACTION_PRIORITY -845
