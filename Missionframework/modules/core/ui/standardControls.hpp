/*
    File: standardControls.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Base controls for every mission dialog, built on the engine's Eden controls.
*/

import RscText;
import RscStructuredText;
import RscButton;
import RscCombo;
import RscListNBox;
import RscControlsGroupNoScrollbars;
import RscButtonMenuOK;
import RscButtonMenuCancel;

import ctrlStatic;
import ctrlStaticTitle;
import ctrlStaticFooter;
import ctrlStaticPictureKeepAspect;
import ctrlButtonPictureKeepAspect;
import ctrlStructuredText;
import ctrlButton;
import ctrlListbox;
import ctrlListNBox;
import ctrlCombo;
import ctrlEdit;
import ctrlCheckbox;
import ctrlProgress;
import ctrlXSliderH;
import ctrlToolbox;
import ctrlControlsGroup;
import ctrlControlsGroupNoScrollbars;
import ctrlMap;

class KPLIB_ui_text: ctrlStatic {
    sizeEx = UI_TEXT_M;
};
class KPLIB_ui_textRight: KPLIB_ui_text {
    style = ST_RIGHT;
};
class KPLIB_ui_textCenter: KPLIB_ui_text {
    style = ST_CENTER;
};
class KPLIB_ui_textMuted: KPLIB_ui_text {
    colorText[] = UI_COLOR_MUTED;
};
class KPLIB_ui_textNumber: KPLIB_ui_textRight {
    font = UI_FONT_NUMBER;
    sizeEx = UI_TEXT_L;
};
class KPLIB_ui_textName: KPLIB_ui_text {
    font = UI_FONT_TITLE;
    sizeEx = UI_TEXT_NAME;
};
class KPLIB_ui_textSmall: KPLIB_ui_textMuted {
    sizeEx = UI_TEXT_S;
};
class KPLIB_ui_textSmallRight: KPLIB_ui_textSmall {
    style = ST_RIGHT;
};
class KPLIB_ui_placeholder: KPLIB_ui_textMuted {
    colorText[] = {1, 1, 1, 0.35};
};
class KPLIB_ui_structuredText: ctrlStructuredText {
    size = UI_TEXT_M;
};
class KPLIB_ui_title: ctrlStaticTitle {
    moving = 0;
    font = UI_FONT_TITLE;
    sizeEx = UI_TEXT_L;
    colorBackground[] = UI_COLOR_ACTIVE;
};
class KPLIB_ui_background: ctrlStatic {
    colorBackground[] = UI_COLOR_PANEL;
};
class KPLIB_ui_footer: ctrlStaticFooter {};
class KPLIB_ui_section: KPLIB_ui_text {
    font = UI_FONT_TITLE;
    colorBackground[] = UI_COLOR_SECTION;
};
class KPLIB_ui_sectionRight: KPLIB_ui_textSmallRight {};
class KPLIB_ui_panel: ctrlStatic {
    colorBackground[] = UI_COLOR_LIST;
};
class KPLIB_ui_track: ctrlStatic {
    colorBackground[] = UI_COLOR_TRACK;
};
class KPLIB_ui_line: ctrlStatic {
    colorBackground[] = UI_COLOR_LINE;
};
class KPLIB_ui_marker: ctrlStatic {
    colorBackground[] = UI_COLOR_ACTIVE;
};
class KPLIB_ui_picture: ctrlStaticPictureKeepAspect {};
class KPLIB_ui_button: ctrlButton {
    sizeEx = UI_TEXT_M;
    colorBackground[] = UI_COLOR_BUTTON;
};
class KPLIB_ui_buttonIcon: ctrlButtonPictureKeepAspect {
    colorBackground[] = UI_COLOR_BUTTON;
    colorBackgroundDisabled[] = UI_COLOR_BUTTON;
    colorDisabled[] = {1, 1, 1, 0.35};
};
class KPLIB_ui_buttonTab: KPLIB_ui_button {
    colorBackground[] = {0, 0, 0, 0};
    colorBackgroundDisabled[] = {0, 0, 0, 0};
    colorTextDisabled[] = {1, 1, 1, 1};
};
class KPLIB_ui_buttonOverlay: KPLIB_ui_buttonTab {
    colorBackgroundActive[] = {1, 1, 1, 0.15};
    colorFocused[] = {0, 0, 0, 0};
};
class KPLIB_ui_buttonPrimary: KPLIB_ui_button {
    default = 1;
    colorBackground[] = UI_COLOR_ACTIVE;
};
class KPLIB_ui_buttonClose: ctrlButtonPictureKeepAspect {
    text = "\a3\ui_f\data\GUI\Rsc\RscDisplayArcadeMap\icon_exit_cross_ca.paa";
    tooltip = "$STR_DISP_CLOSE";
    colorBackground[] = {0, 0, 0, 0};
    colorBackgroundActive[] = {0, 0, 0, 0.3};
    colorFocused[] = {0, 0, 0, 0};
    onButtonClick = "(ctrlParent (_this select 0)) closeDisplay 2;";
};
class KPLIB_ui_listbox: ctrlListbox {
    sizeEx = UI_TEXT_M;
    rowHeight = UI_H(UI_ROW);
};
class KPLIB_ui_listNBox: ctrlListNBox {
    sizeEx = UI_TEXT_M;
    rowHeight = UI_H(UI_ROW);
};
class KPLIB_ui_listRich: KPLIB_ui_listNBox {
    rowHeight = UI_H(UI_LIST_ROW);
    colorBackground[] = UI_COLOR_LIST;
    colorSelectBackground[] = UI_COLOR_ACTIVE;
    colorSelectBackground2[] = UI_COLOR_ACTIVE;
    colorSelectRight[] = {1, 1, 1, 1};
    colorSelect2Right[] = {1, 1, 1, 1};
    colorTextRight[] = UI_COLOR_MUTED;
    font = UI_FONT_LIST;
    columns[] = {0, 0.46, 0.8};
    drawSideArrows = 0;
    idcLeft = -1;
    idcRight = -1;
};
class KPLIB_ui_combo: ctrlCombo {
    sizeEx = UI_TEXT_M;
};
class KPLIB_ui_edit: ctrlEdit {
    sizeEx = UI_TEXT_M;
};
class KPLIB_ui_search: KPLIB_ui_edit {
    colorBackground[] = {0, 0, 0, 0};
    onKeyUp = "params ['_edit']; ((ctrlParent _edit) displayCtrl ((ctrlIDC _edit) + 1)) ctrlShow (ctrlText _edit isEqualTo '');";
};
class KPLIB_ui_checkbox: ctrlCheckbox {};
class KPLIB_ui_progress: ctrlProgress {
    colorBar[] = UI_COLOR_ACTIVE;
    colorFrame[] = {0, 0, 0, 0};
};
class KPLIB_ui_slider: ctrlXSliderH {};
class KPLIB_ui_toolbox: ctrlToolbox {
    sizeEx = UI_TEXT_M;
};
class KPLIB_ui_group: ctrlControlsGroup {};
class KPLIB_ui_groupNoScrollbars: ctrlControlsGroupNoScrollbars {};
class KPLIB_ui_map: ctrlMap {};
