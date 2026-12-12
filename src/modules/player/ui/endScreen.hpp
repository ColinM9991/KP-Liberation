/*
    File: endScreen.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Campaign end screen with the campaign statistics as tiles.
*/

#define END_W 180
#define END_X UI_CENTER_X(END_W)
#define END_Y UI_CENTER_Y(110)
#define END_AT(N) (END_Y + UI_H(N))
#define END_TILE_W ((END_W - 2 * UI_GAP) / 3)
#define END_TILE_H 24
#define END_TILE_X(INDEX) (END_X + UI_W((INDEX) * (END_TILE_W + UI_GAP)))
#define END_TILE_Y(ROW) (END_AT(40 + (ROW) * (END_TILE_H + UI_GAP)))

class KPLIB_player_endScreen {
    idd = 5651;
    movingEnable = 0;

    class controlsBackground {
        class Overlay: ctrlStatic {
            colorBackground[] = UI_COLOR_DIM_OVERLAY;
            x = safeZoneX;
            y = safeZoneY;
            w = safeZoneW;
            h = safeZoneH;
        };
    };

    class controls {
        class Title: KPLIB_ui_textCenter {
            text = "$STR_VICTORY_TITLE";
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_HUGE;
            x = END_X;
            y = END_AT(0);
            w = UI_W(END_W);
            h = UI_H(14);
        };
        class SubTitle: KPLIB_ui_textCenter {
            text = "$STR_VICTORY_TEXT";
            font = UI_FONT_TITLE;
            sizeEx = UI_TEXT_L;
            x = END_X;
            y = END_AT(15);
            w = UI_W(END_W);
            h = UI_H(7);
        };
        class Playtime: KPLIB_ui_textCenter {
            idc = 690;
            colorText[] = UI_COLOR_MUTED;
            x = END_X;
            y = END_AT(23);
            w = UI_W(END_W);
            h = UI_H(UI_ROW);
        };
        class PageLabel: KPLIB_ui_textSmall {
            idc = 691;
            style = ST_CENTER;
            x = END_X;
            y = END_AT(32);
            w = UI_W(END_W);
            h = UI_H(UI_ROW);
        };
        class Tile0: KPLIB_ui_panel {
            idc = 700;
            x = END_TILE_X(0);
            y = END_TILE_Y(0);
            w = UI_W(END_TILE_W);
            h = UI_H(END_TILE_H);
        };
        class TileIcon0: KPLIB_ui_picture {
            idc = 710;
            x = END_TILE_X(0) + UI_W(UI_PAD);
            y = END_TILE_Y(0) + UI_H(UI_PAD);
            w = UI_W(6);
            h = UI_H(6);
        };
        class TileValue0: KPLIB_ui_text {
            idc = 720;
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_XL;
            x = END_TILE_X(0) + UI_W(UI_PAD);
            y = END_TILE_Y(0) + UI_H(9);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(8);
        };
        class TileLabel0: KPLIB_ui_textSmall {
            idc = 730;
            x = END_TILE_X(0) + UI_W(UI_PAD);
            y = END_TILE_Y(0) + UI_H(17);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(UI_ROW);
        };
        class Tile1: KPLIB_ui_panel {
            idc = 701;
            x = END_TILE_X(1);
            y = END_TILE_Y(0);
            w = UI_W(END_TILE_W);
            h = UI_H(END_TILE_H);
        };
        class TileIcon1: KPLIB_ui_picture {
            idc = 711;
            x = END_TILE_X(1) + UI_W(UI_PAD);
            y = END_TILE_Y(0) + UI_H(UI_PAD);
            w = UI_W(6);
            h = UI_H(6);
        };
        class TileValue1: KPLIB_ui_text {
            idc = 721;
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_XL;
            x = END_TILE_X(1) + UI_W(UI_PAD);
            y = END_TILE_Y(0) + UI_H(9);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(8);
        };
        class TileLabel1: KPLIB_ui_textSmall {
            idc = 731;
            x = END_TILE_X(1) + UI_W(UI_PAD);
            y = END_TILE_Y(0) + UI_H(17);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(UI_ROW);
        };
        class Tile2: KPLIB_ui_panel {
            idc = 702;
            x = END_TILE_X(2);
            y = END_TILE_Y(0);
            w = UI_W(END_TILE_W);
            h = UI_H(END_TILE_H);
        };
        class TileIcon2: KPLIB_ui_picture {
            idc = 712;
            x = END_TILE_X(2) + UI_W(UI_PAD);
            y = END_TILE_Y(0) + UI_H(UI_PAD);
            w = UI_W(6);
            h = UI_H(6);
        };
        class TileValue2: KPLIB_ui_text {
            idc = 722;
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_XL;
            x = END_TILE_X(2) + UI_W(UI_PAD);
            y = END_TILE_Y(0) + UI_H(9);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(8);
        };
        class TileLabel2: KPLIB_ui_textSmall {
            idc = 732;
            x = END_TILE_X(2) + UI_W(UI_PAD);
            y = END_TILE_Y(0) + UI_H(17);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(UI_ROW);
        };
        class Tile3: KPLIB_ui_panel {
            idc = 703;
            x = END_TILE_X(0);
            y = END_TILE_Y(1);
            w = UI_W(END_TILE_W);
            h = UI_H(END_TILE_H);
        };
        class TileIcon3: KPLIB_ui_picture {
            idc = 713;
            x = END_TILE_X(0) + UI_W(UI_PAD);
            y = END_TILE_Y(1) + UI_H(UI_PAD);
            w = UI_W(6);
            h = UI_H(6);
        };
        class TileValue3: KPLIB_ui_text {
            idc = 723;
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_XL;
            x = END_TILE_X(0) + UI_W(UI_PAD);
            y = END_TILE_Y(1) + UI_H(9);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(8);
        };
        class TileLabel3: KPLIB_ui_textSmall {
            idc = 733;
            x = END_TILE_X(0) + UI_W(UI_PAD);
            y = END_TILE_Y(1) + UI_H(17);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(UI_ROW);
        };
        class Tile4: KPLIB_ui_panel {
            idc = 704;
            x = END_TILE_X(1);
            y = END_TILE_Y(1);
            w = UI_W(END_TILE_W);
            h = UI_H(END_TILE_H);
        };
        class TileIcon4: KPLIB_ui_picture {
            idc = 714;
            x = END_TILE_X(1) + UI_W(UI_PAD);
            y = END_TILE_Y(1) + UI_H(UI_PAD);
            w = UI_W(6);
            h = UI_H(6);
        };
        class TileValue4: KPLIB_ui_text {
            idc = 724;
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_XL;
            x = END_TILE_X(1) + UI_W(UI_PAD);
            y = END_TILE_Y(1) + UI_H(9);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(8);
        };
        class TileLabel4: KPLIB_ui_textSmall {
            idc = 734;
            x = END_TILE_X(1) + UI_W(UI_PAD);
            y = END_TILE_Y(1) + UI_H(17);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(UI_ROW);
        };
        class Tile5: KPLIB_ui_panel {
            idc = 705;
            x = END_TILE_X(2);
            y = END_TILE_Y(1);
            w = UI_W(END_TILE_W);
            h = UI_H(END_TILE_H);
        };
        class TileIcon5: KPLIB_ui_picture {
            idc = 715;
            x = END_TILE_X(2) + UI_W(UI_PAD);
            y = END_TILE_Y(1) + UI_H(UI_PAD);
            w = UI_W(6);
            h = UI_H(6);
        };
        class TileValue5: KPLIB_ui_text {
            idc = 725;
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_XL;
            x = END_TILE_X(2) + UI_W(UI_PAD);
            y = END_TILE_Y(1) + UI_H(9);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(8);
        };
        class TileLabel5: KPLIB_ui_textSmall {
            idc = 735;
            x = END_TILE_X(2) + UI_W(UI_PAD);
            y = END_TILE_Y(1) + UI_H(17);
            w = UI_W(END_TILE_W - 2 * UI_PAD);
            h = UI_H(UI_ROW);
        };
        class Credits: KPLIB_ui_textCenter {
            text = "$STR_STATS_END1";
            font = UI_FONT_TITLE;
            x = END_X;
            y = END_AT(93);
            w = UI_W(END_W);
            h = UI_H(UI_ROW);
        };
        class Hint: KPLIB_ui_textSmall {
            text = "$STR_STATS_END3";
            style = ST_CENTER;
            x = END_X;
            y = END_AT(99);
            w = UI_W(END_W);
            h = UI_H(UI_ROW);
        };
    };
};
