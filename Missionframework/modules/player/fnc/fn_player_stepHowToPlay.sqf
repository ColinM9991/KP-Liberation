/*
    File: fn_player_stepHowToPlay.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Moves the how to play dialog to the previous or next chapter.

    Parameter(s):
        _step - -1 for the previous chapter, 1 for the next [NUMBER, defaults to 1]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_step", 1, [0]]
];

private _list = (findDisplay HOWTO_IDD) displayCtrl HOWTO_IDC_LIST;

_list lnbSetCurSelRow ((((lnbCurSelRow _list) + _step) max 0) min (HOWTO_PAGES - 1));
