/*
    File: fn_persistence_wipe.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Deletes the save from the mission profile of the server. A save from 0.96.8 or earlier that was not moved over yet is deleted from the
        player profile too, so that the next load does not bring it back.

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
