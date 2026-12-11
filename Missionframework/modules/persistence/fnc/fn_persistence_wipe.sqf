/*
    File: fn_persistence_wipe.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Deletes the save from the server profile.

    Parameter(s):
        None

    Returns:
        Nothing
*/

profileNamespace setVariable [KPLIB_save_key, nil];
saveProfileNamespace;
