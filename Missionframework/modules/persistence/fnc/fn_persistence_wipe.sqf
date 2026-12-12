/*
    File: fn_persistence_wipe.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Deletes the save from the mission profile of the server, and from the player profile when a save from 0.96.8 or earlier is still there,
        so that it is not imported again.

    Parameter(s):
        None

    Returns:
        Nothing
*/

missionProfileNamespace setVariable [KPLIB_save_key, nil];
saveMissionProfileNamespace;

if (!isNil {profileNamespace getVariable KPLIB_save_key}) then {
    profileNamespace setVariable [KPLIB_save_key, nil];
    saveProfileNamespace;
};
