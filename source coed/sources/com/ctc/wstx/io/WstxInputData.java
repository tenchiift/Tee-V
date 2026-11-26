package com.ctc.wstx.io;

import androidx.appcompat.widget.q;
import com.ctc.wstx.util.XmlChars;
import j$.util.stream.IntStream;

/* JADX INFO: loaded from: classes.dex */
public class WstxInputData {
    private static final boolean[] ASCII_NAME_CHARS;
    private static final boolean[] ASCII_NAME_START_CHARS;
    public static final char CHAR_NULL = 0;
    public static final char CHAR_SPACE = ' ';
    public static final char INT_NULL = 0;
    public static final char INT_SPACE = ' ';
    public static final int MAX_UNICODE_CHAR = 1114111;
    protected char[] mInputBuffer;
    protected boolean mXml11 = false;
    protected int mInputPtr = 0;
    protected int mInputEnd = 0;
    protected long mCurrInputProcessed = 0;
    protected int mCurrInputRow = 1;
    protected int mCurrInputRowStart = 0;

    static {
        boolean[] zArr = new boolean[128];
        ASCII_NAME_START_CHARS = zArr;
        IntStream.CC.rangeClosed(97, 122).forEach(new a());
        IntStream.CC.rangeClosed(65, 90).forEach(new b());
        zArr[95] = true;
        boolean[] zArr2 = new boolean[128];
        ASCII_NAME_CHARS = zArr2;
        IntStream.CC.rangeClosed(97, 122).forEach(new c());
        IntStream.CC.rangeClosed(65, 90).forEach(new d());
        IntStream.CC.rangeClosed(48, 57).forEach(new e());
        zArr2[46] = true;
        zArr2[45] = true;
        zArr2[95] = true;
    }

    public static final int findIllegalNameChar(String str, boolean z10, boolean z11) {
        int length = str.length();
        if (length < 1) {
            return -1;
        }
        char cCharAt = str.charAt(0);
        if (cCharAt <= 'z') {
            if (cCharAt < 'a') {
                if (cCharAt < 'A') {
                    if (cCharAt != ':' || z10) {
                        return 0;
                    }
                } else if (cCharAt > 'Z' && cCharAt != '_') {
                    return 0;
                }
            }
        } else if (z11) {
            if (!XmlChars.is11NameStartChar(cCharAt)) {
                return 0;
            }
        } else if (!XmlChars.is10NameStartChar(cCharAt)) {
            return 0;
        }
        for (int i10 = 1; i10 < length; i10++) {
            char cCharAt2 = str.charAt(i10);
            if (cCharAt2 <= 'z') {
                if (cCharAt2 >= 'a') {
                    continue;
                } else if (cCharAt2 <= 'Z') {
                    if (cCharAt2 < 'A' && ((cCharAt2 < '0' || cCharAt2 > '9') && cCharAt2 != '.' && cCharAt2 != '-' && (cCharAt2 != ':' || z10))) {
                        return i10;
                    }
                } else if (cCharAt2 != '_') {
                    return i10;
                }
            } else if (z11) {
                if (!XmlChars.is11NameChar(cCharAt2)) {
                    return i10;
                }
            } else {
                if (!XmlChars.is10NameChar(cCharAt2)) {
                    return i10;
                }
            }
        }
        return -1;
    }

    public static final int findIllegalNmtokenChar(String str, boolean z10, boolean z11) {
        int length = str.length();
        for (int i10 = 1; i10 < length; i10++) {
            char cCharAt = str.charAt(i10);
            if (cCharAt <= 'z') {
                if (cCharAt >= 'a') {
                    continue;
                } else if (cCharAt <= 'Z') {
                    if (cCharAt < 'A' && ((cCharAt < '0' || cCharAt > '9') && cCharAt != '.' && cCharAt != '-' && (cCharAt != ':' || z10))) {
                        return i10;
                    }
                } else if (cCharAt != '_') {
                    return i10;
                }
            } else if (z11) {
                if (!XmlChars.is11NameChar(cCharAt)) {
                    return i10;
                }
            } else {
                if (!XmlChars.is10NameChar(cCharAt)) {
                    return i10;
                }
            }
        }
        return -1;
    }

    public static String getCharDesc(char c10) {
        if (Character.isISOControl(c10)) {
            return q.d(c10, "(CTRL-CHAR, code ", ")");
        }
        if (c10 <= 255) {
            return "'" + c10 + "' (code " + ((int) c10) + ")";
        }
        return "'" + c10 + "' (code " + ((int) c10) + " / 0x" + Integer.toHexString(c10) + ")";
    }

    public static final boolean isNameChar(char c10, boolean z10, boolean z11) {
        if (c10 > 'z') {
            return z11 ? XmlChars.is11NameChar(c10) : XmlChars.is10NameChar(c10);
        }
        if (c10 >= 'a') {
            return true;
        }
        if (c10 > 'Z') {
            return c10 == '_';
        }
        if (c10 >= 'A') {
            return true;
        }
        return (c10 >= '0' && c10 <= '9') || c10 == '.' || c10 == '-' || (c10 == ':' && !z10);
    }

    public static final boolean isNameStartChar(char c10, boolean z10, boolean z11) {
        if (c10 > 'z') {
            return z11 ? XmlChars.is11NameStartChar(c10) : XmlChars.is10NameStartChar(c10);
        }
        if (c10 >= 'a') {
            return true;
        }
        if (c10 < 'A') {
            return c10 == ':' && !z10;
        }
        return c10 <= 'Z' || c10 == '_';
    }

    public static final boolean isSpaceChar(char c10) {
        return c10 <= ' ';
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void lambda$static$0(int i10) {
        ASCII_NAME_START_CHARS[i10] = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void lambda$static$1(int i10) {
        ASCII_NAME_START_CHARS[i10] = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void lambda$static$2(int i10) {
        ASCII_NAME_CHARS[i10] = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void lambda$static$3(int i10) {
        ASCII_NAME_CHARS[i10] = true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static /* synthetic */ void lambda$static$4(int i10) {
        ASCII_NAME_CHARS[i10] = true;
    }

    public void copyBufferStateFrom(WstxInputData wstxInputData) {
        this.mInputBuffer = wstxInputData.mInputBuffer;
        this.mInputPtr = wstxInputData.mInputPtr;
        this.mInputEnd = wstxInputData.mInputEnd;
        this.mCurrInputProcessed = wstxInputData.mCurrInputProcessed;
        this.mCurrInputRow = wstxInputData.mCurrInputRow;
        this.mCurrInputRowStart = wstxInputData.mCurrInputRowStart;
    }

    public final boolean isNameChar(char c10) {
        if (c10 < 128) {
            return ASCII_NAME_CHARS[c10];
        }
        return this.mXml11 ? XmlChars.is11NameChar(c10) : XmlChars.is10NameChar(c10);
    }

    public final boolean isNameStartChar(char c10) {
        if (c10 < 128) {
            return ASCII_NAME_START_CHARS[c10];
        }
        return this.mXml11 ? XmlChars.is11NameStartChar(c10) : XmlChars.is10NameStartChar(c10);
    }
}
