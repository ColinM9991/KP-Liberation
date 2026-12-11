/*
    File: fn_player_openHowToPlay.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Opens the how to play pages over the cinematic camera.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (dialog) exitWith {};

SVAR(howToPlay, true);

createDialog "liberation_tutorial";

[] call KPLIB_fnc_player_startCinematic;

private _display = findDisplay HOWTO_IDD;
private _list = _display displayCtrl HOWTO_IDC_LIST;

for "_page" from 1 to HOWTO_PAGES do {
    _list lbAdd localize format ["STR_TUTO_TITLE%1", _page];
};

_list ctrlAddEventHandler ["LBSelChanged", {
    params ["_list", "_index"];

    private _display = ctrlParent _list;

    (_display displayCtrl HOWTO_IDC_TITLE) ctrlSetText (_list lbText _index);
    (_display displayCtrl HOWTO_IDC_TEXT) ctrlSetStructuredText parseText localize format ["STR_TUTO_TEXT%1", _index + 1];
}];
_display displayAddEventHandler ["Unload", {
    SVAR(howToPlay, false);

    [] call KPLIB_fnc_player_stopCinematic;
}];

_list lbSetCurSel 0;
