package com.ctc.wstx.shaded.msv_core.datatype.regexp;

import com.ctc.wstx.api.InvalidCharHandler;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.text.CharacterIterator;

/* JADX INFO: loaded from: classes.dex */
final class REUtil {
    static final int CACHESIZE = 20;
    static final RegularExpression[] regexCache = new RegularExpression[20];

    private REUtil() {
    }

    public static final int composeFromSurrogates(int i10, int i11) {
        return ((((i10 - InvalidCharHandler.FailingHandler.SURR1_FIRST) << 10) + 65536) + i11) - 56320;
    }

    public static final String createOptionString(int i10) {
        StringBuffer stringBuffer = new StringBuffer(9);
        if ((i10 & 256) != 0) {
            stringBuffer.append('F');
        }
        if ((i10 & 128) != 0) {
            stringBuffer.append('H');
        }
        if ((i10 & 512) != 0) {
            stringBuffer.append('X');
        }
        if ((i10 & 2) != 0) {
            stringBuffer.append('i');
        }
        if ((i10 & 8) != 0) {
            stringBuffer.append('m');
        }
        if ((i10 & 4) != 0) {
            stringBuffer.append('s');
        }
        if ((i10 & 32) != 0) {
            stringBuffer.append('u');
        }
        if ((i10 & 64) != 0) {
            stringBuffer.append('w');
        }
        if ((i10 & 16) != 0) {
            stringBuffer.append('x');
        }
        if ((i10 & 1024) != 0) {
            stringBuffer.append(',');
        }
        return stringBuffer.toString().intern();
    }

    public static RegularExpression createRegex(String str, String str2) throws ParseException {
        RegularExpression regularExpression;
        int options = parseOptions(str2);
        synchronized (regexCache) {
            int i10 = 0;
            while (true) {
                regularExpression = null;
                if (i10 >= 20) {
                    break;
                }
                try {
                    RegularExpression regularExpression2 = regexCache[i10];
                    if (regularExpression2 == null) {
                        i10 = -1;
                        break;
                    }
                    if (regularExpression2.equals(str, options)) {
                        regularExpression = regularExpression2;
                        break;
                    }
                    i10++;
                } catch (Throwable th2) {
                    throw th2;
                }
            }
            if (regularExpression == null) {
                regularExpression = new RegularExpression(str, str2);
                RegularExpression[] regularExpressionArr = regexCache;
                System.arraycopy(regularExpressionArr, 0, regularExpressionArr, 1, 19);
                regularExpressionArr[0] = regularExpression;
            } else if (i10 != 0) {
                RegularExpression[] regularExpressionArr2 = regexCache;
                System.arraycopy(regularExpressionArr2, 0, regularExpressionArr2, 1, i10);
                regularExpressionArr2[0] = regularExpression;
            }
        }
        return regularExpression;
    }

    public static final String decomposeToSurrogates(int i10) {
        int i11 = i10 - 65536;
        return new String(new char[]{(char) ((i11 >> 10) + InvalidCharHandler.FailingHandler.SURR1_FIRST), (char) ((i11 & 1023) + 56320)});
    }

    public static void dumpString(String str) {
        for (int i10 = 0; i10 < str.length(); i10++) {
            System.out.print(Integer.toHexString(str.charAt(i10)));
            System.out.print(" ");
        }
        System.out.println();
    }

    public static final int getOptionValue(int i10) {
        if (i10 == 44) {
            return 1024;
        }
        if (i10 == 70) {
            return 256;
        }
        if (i10 == 72) {
            return 128;
        }
        if (i10 == 88) {
            return 512;
        }
        if (i10 == 105) {
            return 2;
        }
        if (i10 == 109) {
            return 8;
        }
        if (i10 == 115) {
            return 4;
        }
        if (i10 == 117) {
            return 32;
        }
        if (i10 != 119) {
            return i10 != 120 ? 0 : 16;
        }
        return 64;
    }

    public static final boolean isHighSurrogate(int i10) {
        return (i10 & 64512) == 55296;
    }

    public static final boolean isLowSurrogate(int i10) {
        return (i10 & 64512) == 56320;
    }

    public static void main(String[] strArr) {
        String str = null;
        try {
            if (strArr.length == 0) {
                System.out.println("Error:Usage: java REUtil -i|-m|-s|-u|-w|-X regularExpression String");
                System.exit(0);
            }
            String str2 = "";
            String str3 = null;
            for (int i10 = 0; i10 < strArr.length; i10++) {
                if (strArr[i10].length() == 0 || strArr[i10].charAt(0) != '-') {
                    if (str == null) {
                        str = strArr[i10];
                    } else if (str3 == null) {
                        str3 = strArr[i10];
                    } else {
                        System.err.println("Unnecessary: " + strArr[i10]);
                    }
                } else if (strArr[i10].equals("-i")) {
                    str2 = str2 + "i";
                } else if (strArr[i10].equals("-m")) {
                    str2 = str2 + "m";
                } else if (strArr[i10].equals("-s")) {
                    str2 = str2 + "s";
                } else if (strArr[i10].equals("-u")) {
                    str2 = str2 + "u";
                } else if (strArr[i10].equals("-w")) {
                    str2 = str2 + "w";
                } else if (strArr[i10].equals("-X")) {
                    str2 = str2 + "X";
                } else {
                    System.err.println("Unknown option: " + strArr[i10]);
                }
            }
            RegularExpression regularExpression = new RegularExpression(str, str2);
            System.out.println("RegularExpression: " + regularExpression);
            Match match = new Match();
            regularExpression.matches(str3, match);
            for (int i11 = 0; i11 < match.getNumberOfGroups(); i11++) {
                if (i11 == 0) {
                    System.out.print("Matched range for the whole pattern: ");
                } else {
                    System.out.print("[" + i11 + "]: ");
                }
                if (match.getBeginning(i11) < 0) {
                    System.out.println("-1");
                } else {
                    System.out.print(match.getBeginning(i11) + ", " + match.getEnd(i11) + ", ");
                    System.out.println("\"" + match.getCapturedText(i11) + "\"");
                }
            }
        } catch (ParseException e10) {
            if (str == null) {
                e10.printStackTrace();
                return;
            }
            System.err.println("org.apache.xerces.utils.regex.ParseException: " + e10.getMessage());
            System.err.println("        ".concat(str));
            int location = e10.getLocation();
            if (location >= 0) {
                System.err.print("        ");
                for (int i12 = 0; i12 < location; i12++) {
                    System.err.print(aw.ky);
                }
                System.err.println("^");
            }
        } catch (Exception e11) {
            e11.printStackTrace();
        }
    }

    public static boolean matches(String str, String str2) throws ParseException {
        return createRegex(str, null).matches(str2);
    }

    public static boolean matches(String str, String str2, String str3) throws ParseException {
        return createRegex(str, str2).matches(str3);
    }

    public static final int parseOptions(String str) throws ParseException {
        if (str == null) {
            return 0;
        }
        int i10 = 0;
        for (int i11 = 0; i11 < str.length(); i11++) {
            int optionValue = getOptionValue(str.charAt(i11));
            if (optionValue == 0) {
                throw new ParseException("Unknown Option: " + str.substring(i11), -1);
            }
            i10 |= optionValue;
        }
        return i10;
    }

    public static String quoteMeta(String str) {
        int length = str.length();
        StringBuffer stringBuffer = null;
        for (int i10 = 0; i10 < length; i10++) {
            char cCharAt = str.charAt(i10);
            if (".*+?{[()|\\^$".indexOf(cCharAt) >= 0) {
                if (stringBuffer == null) {
                    stringBuffer = new StringBuffer(((length - i10) * 2) + i10);
                    if (i10 > 0) {
                        stringBuffer.append(str.substring(0, i10));
                    }
                }
                stringBuffer.append('\\');
                stringBuffer.append(cCharAt);
            } else if (stringBuffer != null) {
                stringBuffer.append(cCharAt);
            }
        }
        return stringBuffer != null ? stringBuffer.toString() : str;
    }

    public static String stripExtendedComment(String str) {
        int length = str.length();
        StringBuffer stringBuffer = new StringBuffer(length);
        int i10 = 0;
        while (i10 < length) {
            int i11 = i10 + 1;
            char cCharAt = str.charAt(i10);
            if (cCharAt != '\t' && cCharAt != '\n' && cCharAt != '\f' && cCharAt != '\r' && cCharAt != ' ') {
                if (cCharAt == '#') {
                    while (true) {
                        i10 = i11;
                        if (i10 >= length) {
                            break;
                        }
                        i11 = i10 + 1;
                        char cCharAt2 = str.charAt(i10);
                        if (cCharAt2 == '\r' || cCharAt2 == '\n') {
                        }
                    }
                } else if (cCharAt != '\\' || i11 >= length) {
                    stringBuffer.append(cCharAt);
                } else {
                    char cCharAt3 = str.charAt(i11);
                    if (cCharAt3 == '#' || cCharAt3 == '\t' || cCharAt3 == '\n' || cCharAt3 == '\f' || cCharAt3 == '\r' || cCharAt3 == ' ') {
                        stringBuffer.append(cCharAt3);
                    } else {
                        stringBuffer.append('\\');
                        stringBuffer.append(cCharAt3);
                    }
                    i10 += 2;
                }
            }
            i10 = i11;
        }
        return stringBuffer.toString();
    }

    public static final String substring(CharacterIterator characterIterator, int i10, int i11) {
        int i12 = i11 - i10;
        char[] cArr = new char[i12];
        for (int i13 = 0; i13 < i12; i13++) {
            cArr[i13] = characterIterator.setIndex(i13 + i10);
        }
        return new String(cArr);
    }
}
