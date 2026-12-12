/*
    File: fn_core_getMachineName.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the name this machine uses in log lines.

    Parameter(s):
        None

    Returns:
        Machine name [STRING]
*/

if (isDedicated) exitWith {"Server"};

name player
