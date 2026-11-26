package com.ctc.wstx.shaded.msv_core.datatype.xsd;

/* JADX INFO: loaded from: classes.dex */
public class UnicodeUtil {
    public static int countLength(String str) {
        int length = str.length();
        int i10 = 0;
        for (int i11 = 0; i11 < length; i11++) {
            char cCharAt = str.charAt(i11);
            if (55296 > cCharAt || cCharAt >= 56320) {
                i10++;
            }
        }
        return i10;
    }
}
