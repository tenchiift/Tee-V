package com.ctc.wstx.shaded.msv_core.scanner.dtd;

/* JADX INFO: loaded from: classes.dex */
public class XmlNames {
    private XmlNames() {
    }

    public static boolean isNCNmtoken(String str) {
        return isNmtoken(str) && str.indexOf(58) < 0;
    }

    public static boolean isName(String str) {
        if (str == null) {
            return false;
        }
        char cCharAt = str.charAt(0);
        if (!XmlChars.isLetter(cCharAt) && cCharAt != '_' && cCharAt != ':') {
            return false;
        }
        for (int i10 = 1; i10 < str.length(); i10++) {
            if (!XmlChars.isNameChar(str.charAt(i10))) {
                return false;
            }
        }
        return true;
    }

    public static boolean isNmtoken(String str) {
        int length = str.length();
        for (int i10 = 0; i10 < length; i10++) {
            if (!XmlChars.isNameChar(str.charAt(i10))) {
                return false;
            }
        }
        return true;
    }

    public static boolean isQualifiedName(String str) {
        if (str == null) {
            return false;
        }
        int iIndexOf = str.indexOf(58);
        if (iIndexOf <= 0) {
            return isUnqualifiedName(str);
        }
        return str.lastIndexOf(58) == iIndexOf && isUnqualifiedName(str.substring(0, iIndexOf)) && isUnqualifiedName(str.substring(iIndexOf + 1));
    }

    public static boolean isUnqualifiedName(String str) {
        if (str == null || str.length() == 0) {
            return false;
        }
        char cCharAt = str.charAt(0);
        if (!XmlChars.isLetter(cCharAt) && cCharAt != '_') {
            return false;
        }
        for (int i10 = 1; i10 < str.length(); i10++) {
            if (!XmlChars.isNCNameChar(str.charAt(i10))) {
                return false;
            }
        }
        return true;
    }
}
