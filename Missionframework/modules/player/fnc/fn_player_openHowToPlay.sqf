/*
    File: fn_player_openHowToPlay.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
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
    [_list, format ["%1. %2", _page, localize format ["STR_TUTO_TITLE%1", _page]]] call KPLIB_fnc_core_addListRow;
};

_list ctrlAddEventHandler ["LBSelChanged", {
    params ["_list", "_index"];

    private _display = ctrlParent _list;

    (_display displayCtrl HOWTO_IDC_CHAPTER) ctrlSetText format [localize "STR_TUTO_CHAPTER", _index + 1, HOWTO_PAGES];
    (_display displayCtrl HOWTO_IDC_TITLE) ctrlSetText localize format ["STR_TUTO_TITLE%1", _index + 1];
    (_display displayCtrl HOWTO_IDC_TEXT) ctrlSetStructuredText parseText localize format ["STR_TUTO_TEXT%1", _index + 1];
    (_display displayCtrl HOWTO_IDC_PREVIOUS) ctrlEnable (_index > 0);
    (_display displayCtrl HOWTO_IDC_NEXT) ctrlEnable (_index < HOWTO_PAGES - 1);

    _list lnbSetPicture [[_index, 0], UI_ICON_CHECK];
    _list lnbSetPictureColor [[_index, 0], UI_RGBA_SUPPLIES];
    _list lnbSetPictureColorSelected [[_index, 0], UI_RGBA_WHITE];
}];
_display displayAddEventHandler ["Unload", {
    SVAR(howToPlay, false);

    [] call KPLIB_fnc_player_stopCinematic;
}];

_list lnbSetCurSelRow 0;
