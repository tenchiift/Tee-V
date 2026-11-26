package com.ctc.wstx.shaded.msv.xsd_util;

import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public class XmlChars {
    private XmlChars() {
    }

    public static boolean isChar(int i10) {
        if ((i10 >= 32 && i10 <= 55295) || i10 == 10 || i10 == 9 || i10 == 13) {
            return true;
        }
        if (i10 < 57344 || i10 > 65533) {
            return i10 >= 65536 && i10 <= 1114111;
        }
        return true;
    }

    private static boolean isCompatibilityChar(char c10) {
        int i10 = (c10 >> '\b') & SnappyFramed.STREAM_IDENTIFIER_FLAG;
        if (i10 == 0) {
            return c10 == 170 || c10 == 181 || c10 == 186;
        }
        if (i10 == 1) {
            return (c10 >= 306 && c10 <= 307) || (c10 >= 319 && c10 <= 320) || c10 == 329 || c10 == 383 || ((c10 >= 452 && c10 <= 460) || (c10 >= 497 && c10 <= 499));
        }
        if (i10 == 2) {
            return (c10 >= 688 && c10 <= 696) || (c10 >= 736 && c10 <= 740);
        }
        if (i10 == 3) {
            return c10 == 890;
        }
        if (i10 == 5) {
            return c10 == 1415;
        }
        if (i10 == 14) {
            return c10 >= 3804 && c10 <= 3805;
        }
        if (i10 == 17) {
            return c10 == 4353 || c10 == 4356 || c10 == 4360 || c10 == 4362 || c10 == 4365 || (c10 >= 4371 && c10 <= 4411) || c10 == 4413 || c10 == 4415 || ((c10 >= 4417 && c10 <= 4427) || c10 == 4429 || c10 == 4431 || ((c10 >= 4433 && c10 <= 4435) || ((c10 >= 4438 && c10 <= 4440) || c10 == 4450 || c10 == 4452 || c10 == 4454 || c10 == 4456 || ((c10 >= 4458 && c10 <= 4460) || ((c10 >= 4463 && c10 <= 4465) || c10 == 4468 || ((c10 >= 4470 && c10 <= 4509) || ((c10 >= 4511 && c10 <= 4514) || ((c10 >= 4521 && c10 <= 4522) || ((c10 >= 4524 && c10 <= 4525) || ((c10 >= 4528 && c10 <= 4534) || c10 == 4537 || c10 == 4539 || ((c10 >= 4547 && c10 <= 4586) || ((c10 >= 4588 && c10 <= 4591) || (c10 >= 4593 && c10 <= 4600)))))))))))));
        }
        if (i10 == 32) {
            return c10 == 8319;
        }
        if (i10 == 33) {
            return c10 == 8450 || c10 == 8455 || (c10 >= 8458 && c10 <= 8467) || c10 == 8469 || ((c10 >= 8472 && c10 <= 8477) || c10 == 8484 || c10 == 8488 || ((c10 >= 8492 && c10 <= 8493) || ((c10 >= 8495 && c10 <= 8504) || (c10 >= 8544 && c10 <= 8575))));
        }
        if (i10 == 48) {
            return c10 >= 12443 && c10 <= 12444;
        }
        if (i10 == 49) {
            return c10 >= 12593 && c10 <= 12686;
        }
        switch (i10) {
            case 249:
            case 250:
            case 251:
            case 252:
            case 253:
            case 254:
            case SnappyFramed.STREAM_IDENTIFIER_FLAG /* 255 */:
                return true;
            default:
                return false;
        }
    }

    private static boolean isExtender(char c10) {
        if (c10 == 183 || c10 == 720 || c10 == 721 || c10 == 903 || c10 == 1600 || c10 == 3654 || c10 == 3782 || c10 == 12293) {
            return true;
        }
        if (c10 >= 12337 && c10 <= 12341) {
            return true;
        }
        if (c10 < 12445 || c10 > 12446) {
            return c10 >= 12540 && c10 <= 12542;
        }
        return true;
    }

    public static boolean isLetter(char c10) {
        if (c10 >= 'a' && c10 <= 'z') {
            return true;
        }
        if (c10 == '/') {
            return false;
        }
        if (c10 >= 'A' && c10 <= 'Z') {
            return true;
        }
        int type = Character.getType(c10);
        if (type == 1 || type == 2 || type == 3 || type == 5 || type == 10) {
            return !isCompatibilityChar(c10) && (c10 < 8413 || c10 > 8416);
        }
        return (c10 >= 699 && c10 <= 705) || c10 == 1369 || c10 == 1765 || c10 == 1766;
    }

    private static boolean isLetter2(char c10) {
        if (c10 >= 'a' && c10 <= 'z') {
            return true;
        }
        if (c10 == '>') {
            return false;
        }
        if (c10 >= 'A' && c10 <= 'Z') {
            return true;
        }
        int type = Character.getType(c10);
        if (type == 16) {
            return c10 == 1757;
        }
        switch (type) {
            case 1:
            case 2:
            case 3:
            case 4:
            case 5:
            case 6:
            case 7:
            case 8:
            case 9:
            case 10:
                return !isCompatibilityChar(c10) && (c10 < 8413 || c10 > 8416);
            default:
                return c10 == 903 || c10 == 8494;
        }
    }

    public static boolean isNCNameChar(char c10) {
        return c10 != ':' && isNameChar(c10);
    }

    public static boolean isNameChar(char c10) {
        if (isLetter2(c10)) {
            return true;
        }
        if (c10 == '>') {
            return false;
        }
        return c10 == '.' || c10 == '-' || c10 == '_' || c10 == ':' || isExtender(c10);
    }

    public static boolean isSpace(char c10) {
        return c10 == ' ' || c10 == '\t' || c10 == '\n' || c10 == '\r';
    }
}
