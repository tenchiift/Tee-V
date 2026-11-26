package com.ctc.wstx.util;

import java.util.Collection;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public final class StringUtil {
    static final char CHAR_SPACE = ' ';
    private static final int EOS = 65536;
    private static final char INT_SPACE = ' ';
    static String sLF;

    public static void appendLF(StringBuilder sb2) {
        sb2.append(getLF());
    }

    public static String concatEntries(Collection<?> collection, String str, String str2) {
        if (str2 == null) {
            str2 = str;
        }
        int size = collection.size();
        StringBuilder sb2 = new StringBuilder((size << 3) + 16);
        Iterator<?> it = collection.iterator();
        int i10 = 0;
        while (it.hasNext()) {
            if (i10 != 0) {
                if (i10 == size - 1) {
                    sb2.append(str2);
                } else {
                    sb2.append(str);
                }
            }
            i10++;
            sb2.append(it.next());
        }
        return sb2.toString();
    }

    public static boolean encodingStartsWith(String str, String str2) {
        int i10;
        char cCharAt;
        int i11;
        char cCharAt2;
        int length = str.length();
        int length2 = str2.length();
        int i12 = 0;
        int i13 = 0;
        while (true) {
            if (i12 >= length && i13 >= length2) {
                return true;
            }
            if (i12 >= length) {
                i10 = i12;
                cCharAt = 0;
            } else {
                i10 = i12 + 1;
                cCharAt = str.charAt(i12);
            }
            if (i13 >= length2) {
                i11 = i13;
                cCharAt2 = 0;
            } else {
                i11 = i13 + 1;
                cCharAt2 = str2.charAt(i13);
            }
            if (cCharAt != cCharAt2) {
                while (true) {
                    if (cCharAt > ' ' && cCharAt != '_' && cCharAt != '-') {
                        break;
                    }
                    if (i10 >= length) {
                        cCharAt = 0;
                    } else {
                        int i14 = i10 + 1;
                        char cCharAt3 = str.charAt(i10);
                        i10 = i14;
                        cCharAt = cCharAt3;
                    }
                }
                while (true) {
                    if (cCharAt2 > ' ' && cCharAt2 != '_' && cCharAt2 != '-') {
                        break;
                    }
                    if (i11 >= length2) {
                        cCharAt2 = 0;
                    } else {
                        int i15 = i11 + 1;
                        char cCharAt4 = str2.charAt(i11);
                        i11 = i15;
                        cCharAt2 = cCharAt4;
                    }
                }
                if (cCharAt == cCharAt2) {
                    continue;
                } else {
                    if (cCharAt2 == 0) {
                        return true;
                    }
                    if (cCharAt == 0 || Character.toLowerCase(cCharAt) != Character.toLowerCase(cCharAt2)) {
                        return false;
                    }
                }
            }
            i12 = i10;
            i13 = i11;
        }
    }

    public static boolean equalEncodings(String str, String str2) {
        int i10;
        int iCharAt;
        int i11;
        int iCharAt2;
        int length = str.length();
        int length2 = str2.length();
        int i12 = 0;
        int i13 = 0;
        while (true) {
            if (i12 >= length && i13 >= length2) {
                return true;
            }
            if (i12 >= length) {
                i10 = i12;
                iCharAt = 65536;
            } else {
                i10 = i12 + 1;
                iCharAt = str.charAt(i12);
            }
            if (i13 >= length2) {
                i11 = i13;
                iCharAt2 = 65536;
            } else {
                i11 = i13 + 1;
                iCharAt2 = str2.charAt(i13);
            }
            if (iCharAt != iCharAt2) {
                while (true) {
                    if (iCharAt > 32 && iCharAt != 95 && iCharAt != 45) {
                        break;
                    }
                    if (i10 >= length) {
                        iCharAt = 65536;
                    } else {
                        int i14 = i10 + 1;
                        char cCharAt = str.charAt(i10);
                        i10 = i14;
                        iCharAt = cCharAt;
                    }
                }
                while (true) {
                    if (iCharAt2 > 32 && iCharAt2 != 95 && iCharAt2 != 45) {
                        break;
                    }
                    if (i11 >= length2) {
                        iCharAt2 = 65536;
                    } else {
                        int i15 = i11 + 1;
                        char cCharAt2 = str2.charAt(i11);
                        i11 = i15;
                        iCharAt2 = cCharAt2;
                    }
                }
                if (iCharAt != iCharAt2) {
                    if (iCharAt != 65536 && iCharAt2 != 65536) {
                        if (iCharAt >= 127) {
                            iCharAt = Character.toLowerCase((char) iCharAt);
                        } else if (iCharAt <= 90 && iCharAt >= 65) {
                            iCharAt += 32;
                        }
                        if (iCharAt2 >= 127) {
                            iCharAt2 = Character.toLowerCase((char) iCharAt2);
                        } else if (iCharAt2 <= 90 && iCharAt2 >= 65) {
                            iCharAt2 += 32;
                        }
                        if (iCharAt != iCharAt2) {
                        }
                    }
                    return false;
                }
                continue;
            }
            i12 = i10;
            i13 = i11;
        }
    }

    public static String getLF() {
        String str = sLF;
        if (str != null) {
            return str;
        }
        try {
            String property = System.getProperty("line.separator");
            sLF = property == null ? "\n" : property;
            return property;
        } catch (Throwable unused) {
            sLF = "\n";
            return "\n";
        }
    }

    public static boolean isAllWhitespace(String str) {
        int length = str.length();
        for (int i10 = 0; i10 < length; i10++) {
            if (str.charAt(i10) > ' ') {
                return false;
            }
        }
        return true;
    }

    public static boolean isAllWhitespace(char[] cArr, int i10, int i11) {
        int i12 = i11 + i10;
        while (i10 < i12) {
            if (cArr[i10] > ' ') {
                return false;
            }
            i10++;
        }
        return true;
    }

    public static final boolean isSpace(char c10) {
        return c10 <= ' ';
    }

    public static boolean matches(String str, char[] cArr, int i10, int i11) {
        if (str.length() != i11) {
            return false;
        }
        for (int i12 = 0; i12 < i11; i12++) {
            if (str.charAt(i12) != cArr[i10 + i12]) {
                return false;
            }
        }
        return true;
    }

    public static String normalizeSpaces(char[] cArr, int i10, int i11) {
        int i12;
        char c10;
        int i13 = i11 - 1;
        int i14 = i10;
        while (i14 <= i13 && cArr[i14] == ' ') {
            i14++;
        }
        if (i14 > i13) {
            return "";
        }
        int i15 = i13;
        while (i15 > i14 && cArr[i15] == ' ') {
            i15--;
        }
        int i16 = i14 + 1;
        while (i16 < i15) {
            if (cArr[i16] != ' ') {
                i16++;
            } else {
                if (cArr[i16 + 1] == ' ') {
                    break;
                }
                i16 += 2;
            }
        }
        if (i16 >= i15) {
            if (i14 == i10 && i15 == i13) {
                return null;
            }
            return new String(cArr, i14, (i15 - i14) + 1);
        }
        StringBuilder sb2 = new StringBuilder(i15 - i14);
        sb2.append(cArr, i14, i16 - i14);
        while (i16 <= i15) {
            int i17 = i16 + 1;
            char c11 = cArr[i16];
            if (c11 == ' ') {
                sb2.append(' ');
                while (true) {
                    i12 = i17 + 1;
                    c10 = cArr[i17];
                    if (c10 != ' ') {
                        break;
                    }
                    i17 = i12;
                }
                sb2.append(c10);
                i16 = i12;
            } else {
                sb2.append(c11);
                i16 = i17;
            }
        }
        return sb2.toString();
    }

    public static String trimEncoding(String str, boolean z10) {
        char cCharAt;
        int length = str.length();
        int i10 = 0;
        while (i10 < length && (cCharAt = str.charAt(i10)) > ' ' && Character.isLetterOrDigit(cCharAt)) {
            i10++;
        }
        if (i10 == length) {
            return str;
        }
        StringBuilder sb2 = new StringBuilder();
        if (i10 > 0) {
            sb2.append(str.substring(0, i10));
        }
        while (i10 < length) {
            char cCharAt2 = str.charAt(i10);
            if (cCharAt2 > ' ' && Character.isLetterOrDigit(cCharAt2)) {
                if (z10) {
                    cCharAt2 = Character.toUpperCase(cCharAt2);
                }
                sb2.append(cCharAt2);
            }
            i10++;
        }
        return sb2.toString();
    }
}
