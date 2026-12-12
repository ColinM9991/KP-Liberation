class intro1 {
    name = "intro1";
    duration = 4;
    idd = -1;
    movingEnable = false;
    controls[]= {
        GenericLabelShadow, GenericLabel2
    };
    class GenericLabel2 {
        idc = -1;
        type =  CT_STATIC ;
        style = ST_CENTER;
        colorText[] = COLOR_WHITE;
        colorBackground[] = COLOR_NOALPHA;
        font = FontM;
        sizeEx = 0.035 * safezoneH;
        x = 0.3 * safezoneW + safezoneX;
        w = 0.4 * safezoneW;
        y = 0.65 * safezoneH + safezoneY;
        h = 0.1 * safezoneH;
        text = "[GREUH], the Killah Potatoes and ColinM9991 present";
        shadow = 1;
    };
    class GenericLabelShadow: GenericLabel2 {
        shadow = 2;
    };
};
class intro2 {
    name = "intro2";
    duration = 7;
    idd = -1;
    movingEnable = false;
    controls[] = {
        VersionLabelShadow, Splash, VersionLabel
    };
    class Splash {
        idc = -1;
        type =  CT_STATIC ;
        style = ST_PICTURE;
        colorText[] = COLOR_WHITE;
        colorBackground[] = COLOR_NOALPHA;
        font = FontM;
        sizeEx = 0.1 * safezoneH;
        x = 0.325 * safezoneW + safezoneX;
        w = 0.35 * safezoneW;
        y = 0.2 * safezoneH + safezoneY;
        h = 0.6 * safezoneH;
        text = "res\splash_libe2.paa";
    };
    class VersionLabel {
        idc = -1;
        type =  CT_STATIC ;
        style = ST_CENTER;
        shadow = 1;
        colorText[] = COLOR_WHITE;
        colorBackground[] = COLOR_NOALPHA;
        font = FontM;
        sizeEx = 0.035 * safezoneH;
        x = 0.45 * safezoneW + safezoneX;
        w = 0.3 * safezoneW;
        y = 0.65 * safezoneH + safezoneY;
        h = 0.1 * safezoneH;
        text = $STR_MISSION_VERSION;
    };
    class VersionLabelShadow: VersionLabel {
        shadow = 2;
        font = FontM;
    };
};
class fasttravel {
    name = "fasttravel";
    duration = 4;
    idd = -1;
    movingEnable = true;
    controls[] = {
        OuterBackground,GenericLabel111
    };
    class OuterBackground {
        idc = -1;
        type =  CT_STATIC ;
        style = ST_LEFT;
        colorText[] = COLOR_BLACK;
        colorBackground[] = COLOR_BLACK;
        font = FontM;
        sizeEx = 0.023;
        x = -3; y = -3;
        w = 9;  h = 9;
        text = "";
    };
    class GenericLabel111 {
        idc = -1;
        type =  CT_STATIC ;
        style = ST_CENTER;
        colorText[] = COLOR_WHITE;
        colorBackground[] = COLOR_NOALPHA;
        font = FontM;
        sizeEx = 0.03;
        x = 0; y = 0.75;
        w = 1.0;  h = 0.1;
        text = $STR_DEPLOY_IN_PROGRESS;
    };
};
