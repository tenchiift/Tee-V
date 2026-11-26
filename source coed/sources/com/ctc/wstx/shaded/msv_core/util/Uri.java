package com.ctc.wstx.shaded.msv_core.util;

import java.io.UnsupportedEncodingException;
import java.net.MalformedURLException;
import java.net.URL;

/* JADX INFO: loaded from: classes.dex */
public class Uri {
    private static final String HEX_DIGITS = "0123456789abcdef";
    private static String excluded = "<>\"{}|\\^`";
    private static String utf8 = "UTF-8";

    public static String escapeDisallowedChars(String str) {
        byte[] bytes;
        int length = str.length();
        StringBuffer stringBuffer = null;
        int i10 = 0;
        while (true) {
            int i11 = i10;
            while (true) {
                if (i11 == length) {
                    if (i10 != 0) {
                        break;
                    }
                    break;
                }
                if (isExcluded(str.charAt(i11))) {
                    break;
                }
                i11++;
            }
            if (stringBuffer == null) {
                stringBuffer = new StringBuffer();
            }
            if (i11 > i10) {
                stringBuffer.append(str.substring(i10, i11));
                i10 = i11;
            }
            if (i11 == length) {
                return stringBuffer.toString();
            }
            do {
                i11++;
                if (i11 >= length) {
                    break;
                }
            } while (isExcluded(str.charAt(i11)));
            String strSubstring = str.substring(i10, i11);
            try {
                bytes = strSubstring.getBytes(utf8);
            } catch (UnsupportedEncodingException unused) {
                utf8 = "UTF8";
                try {
                    bytes = strSubstring.getBytes("UTF8");
                } catch (UnsupportedEncodingException unused2) {
                }
            }
            for (int i12 = 0; i12 < bytes.length; i12++) {
                stringBuffer.append('%');
                stringBuffer.append(HEX_DIGITS.charAt((bytes[i12] & 255) >> 4));
                stringBuffer.append(HEX_DIGITS.charAt(bytes[i12] & 15));
            }
            i10 = i11;
        }
        return str;
    }

    public static boolean hasFragmentId(String str) {
        return str.indexOf(35) >= 0;
    }

    public static boolean isAbsolute(String str) {
        char cCharAt;
        int iIndexOf = str.indexOf(58);
        if (iIndexOf < 0) {
            return false;
        }
        do {
            iIndexOf--;
            if (iIndexOf < 0) {
                return true;
            }
            cCharAt = str.charAt(iIndexOf);
            if (cCharAt == '#' || cCharAt == '/') {
                break;
            }
        } while (cCharAt != '?');
        return false;
    }

    private static boolean isAlpha(char c10) {
        if ('a' > c10 || c10 > 'z') {
            return 'A' <= c10 && c10 <= 'Z';
        }
        return true;
    }

    private static boolean isDigit(char c10) {
        return '0' <= c10 && c10 <= '9';
    }

    private static boolean isExcluded(char c10) {
        return c10 <= ' ' || c10 >= 127 || excluded.indexOf(c10) >= 0;
    }

    private static boolean isHexDigit(char c10) {
        if ('a' > c10 || c10 > 'f') {
            return ('A' <= c10 && c10 <= 'F') || isDigit(c10);
        }
        return true;
    }

    private static boolean isSchemeChar(char c10) {
        return isAlpha(c10) || isDigit(c10) || c10 == '+' || c10 == '-' || c10 == '.';
    }

    public static boolean isValid(String str) {
        return isValidPercent(str) && isValidFragment(str) && isValidScheme(str);
    }

    private static boolean isValidFragment(String str) {
        int iIndexOf = str.indexOf(35);
        return iIndexOf < 0 || str.indexOf(35, iIndexOf + 1) < 0;
    }

    private static boolean isValidPercent(String str) {
        int i10;
        int length = str.length();
        for (int i11 = 0; i11 < length; i11++) {
            if (str.charAt(i11) == '%' && ((i10 = i11 + 2) >= length || !isHexDigit(str.charAt(i11 + 1)) || !isHexDigit(str.charAt(i10)))) {
                return false;
            }
        }
        return true;
    }

    private static boolean isValidScheme(String str) {
        if (!isAbsolute(str)) {
            return true;
        }
        int iIndexOf = str.indexOf(58);
        if (iIndexOf == 0 || iIndexOf + 1 == str.length() || !isAlpha(str.charAt(0))) {
            return false;
        }
        do {
            iIndexOf--;
            if (iIndexOf <= 0) {
                return true;
            }
        } while (isSchemeChar(str.charAt(iIndexOf)));
        return false;
    }

    public static String resolve(String str, String str2) {
        if (!isAbsolute(str2) && str != null && isAbsolute(str)) {
            try {
                return new URL(new URL(str), str2).toString();
            } catch (MalformedURLException unused) {
            }
        }
        return str2;
    }
}
