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
import ctrlStructuredText;
import ctrlButton;
import ctrlButtonClose;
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
    colorBackground[] = UI_COLOR_SECTION;
};
class KPLIB_ui_picture: ctrlStaticPictureKeepAspect {};
class KPLIB_ui_button: ctrlButton {
    sizeEx = UI_TEXT_M;
};
class KPLIB_ui_buttonPrimary: KPLIB_ui_button {
    default = 1;
    colorBackground[] = UI_COLOR_ACTIVE;
};
class KPLIB_ui_buttonClose: ctrlButtonClose {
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
class KPLIB_ui_combo: ctrlCombo {
    sizeEx = UI_TEXT_M;
};
class KPLIB_ui_edit: ctrlEdit {
    sizeEx = UI_TEXT_M;
};
class KPLIB_ui_checkbox: ctrlCheckbox {};
class KPLIB_ui_progress: ctrlProgress {
    colorBar[] = UI_COLOR_ACTIVE;
};
class KPLIB_ui_slider: ctrlXSliderH {};
class KPLIB_ui_toolbox: ctrlToolbox {
    sizeEx = UI_TEXT_M;
};
class KPLIB_ui_group: ctrlControlsGroup {};
class KPLIB_ui_groupNoScrollbars: ctrlControlsGroupNoScrollbars {};
class KPLIB_ui_map: ctrlMap {};
