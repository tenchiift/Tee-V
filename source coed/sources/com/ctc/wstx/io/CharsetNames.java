package com.ctc.wstx.io;

import com.ctc.wstx.util.StringUtil;
import java.io.OutputStreamWriter;
import java.io.Writer;

/* JADX INFO: loaded from: classes.dex */
public final class CharsetNames {
    public static final String CS_EBCDIC_SUBSET = "IBM037";
    public static final String CS_ISO_LATIN1 = "ISO-8859-1";
    public static final String CS_SHIFT_JIS = "Shift_JIS";
    public static final String CS_US_ASCII = "US-ASCII";
    public static final String CS_UTF16 = "UTF-16";
    public static final String CS_UTF16BE = "UTF-16BE";
    public static final String CS_UTF16LE = "UTF-16LE";
    public static final String CS_UTF32 = "UTF-32";
    public static final String CS_UTF32BE = "UTF-32BE";
    public static final String CS_UTF32LE = "UTF-32LE";
    public static final String CS_UTF8 = "UTF-8";

    public static String findEncodingFor(Writer writer) {
        if (writer instanceof OutputStreamWriter) {
            return normalize(((OutputStreamWriter) writer).getEncoding());
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0121 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:102:0x0122  */
    /* JADX WARN: Code duplicated, block: B:104:0x0128 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:105:0x0129  */
    /* JADX WARN: Code duplicated, block: B:107:0x0131 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:108:0x0132  */
    /* JADX WARN: Code duplicated, block: B:110:0x013a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:111:0x013b  */
    /* JADX WARN: Code duplicated, block: B:113:0x0141 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:114:0x0142  */
    /* JADX WARN: Code duplicated, block: B:116:0x014a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:117:0x014b  */
    /* JADX WARN: Code duplicated, block: B:119:0x0151 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:120:0x0152  */
    /* JADX WARN: Code duplicated, block: B:121:0x0154  */
    /* JADX WARN: Code duplicated, block: B:123:0x015c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:124:0x015d  */
    /* JADX WARN: Code duplicated, block: B:126:0x0165 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:127:0x0166  */
    /* JADX WARN: Code duplicated, block: B:129:0x016c A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:130:0x016d  */
    /* JADX WARN: Code duplicated, block: B:132:0x0173 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:133:0x0174  */
    /* JADX WARN: Code duplicated, block: B:135:0x017a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:136:0x017b  */
    /* JADX WARN: Code duplicated, block: B:138:0x0181 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:139:0x0182  */
    /* JADX WARN: Code duplicated, block: B:211:0x0263  */
    /* JADX WARN: Code duplicated, block: B:213:0x026b  */
    /* JADX WARN: Code duplicated, block: B:215:0x0280  */
    /* JADX WARN: Code duplicated, block: B:221:0x0299  */
    /* JADX WARN: Code duplicated, block: B:223:0x02a1 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:41:0x0073  */
    /* JADX WARN: Code duplicated, block: B:43:0x007b A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:44:0x007c  */
    /* JADX WARN: Code duplicated, block: B:75:0x00dd  */
    /* JADX WARN: Code duplicated, block: B:78:0x00e5  */
    /* JADX WARN: Code duplicated, block: B:80:0x00ed  */
    /* JADX WARN: Code duplicated, block: B:82:0x00f1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:83:0x00f3  */
    /* JADX WARN: Code duplicated, block: B:85:0x00f7  */
    /* JADX WARN: Code duplicated, block: B:87:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:89:0x00ff A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:90:0x0101  */
    /* JADX WARN: Code duplicated, block: B:93:0x0107  */
    /* JADX WARN: Code duplicated, block: B:95:0x010f A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:96:0x0110  */
    /* JADX WARN: Code duplicated, block: B:98:0x0118 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:99:0x0119  */
    /* JADX WARN: Instruction removed from duplicated block: B:213:0x026b, please report this as an issue */
    public static String normalize(String str) {
        char cCharAt;
        String strSubstring;
        char cCharAt2;
        String strSubstring2 = str;
        if (strSubstring2 != null && strSubstring2.length() >= 3) {
            boolean z10 = false;
            char cCharAt3 = strSubstring2.charAt(0);
            if ((cCharAt3 == 'c' || cCharAt3 == 'C') && ((cCharAt = strSubstring2.charAt(1)) == 's' || cCharAt == 'S')) {
                strSubstring2 = strSubstring2.substring(2);
                cCharAt3 = strSubstring2.charAt(0);
                z10 = true;
            }
            if (cCharAt3 == 'A') {
                if (StringUtil.equalEncodings(strSubstring2, "ASCII")) {
                    return CS_US_ASCII;
                }
            } else if (cCharAt3 == 'C') {
                if (StringUtil.encodingStartsWith(strSubstring2, "cp")) {
                    return "IBM" + StringUtil.trimEncoding(strSubstring2, true).substring(2);
                }
                if (StringUtil.encodingStartsWith(strSubstring2, "cs") && StringUtil.encodingStartsWith(strSubstring2, "csIBM")) {
                    return StringUtil.trimEncoding(strSubstring2, true).substring(2);
                }
            } else if (cCharAt3 == 'E') {
                if (!strSubstring2.startsWith("EBCDIC-CP-") || strSubstring2.startsWith("ebcdic-cp-")) {
                    strSubstring = StringUtil.trimEncoding(strSubstring2, true).substring(8);
                    if (!strSubstring.equals("US") || strSubstring.equals("CA") || strSubstring.equals("WT") || strSubstring.equals("NL")) {
                        return CS_EBCDIC_SUBSET;
                    }
                    if (strSubstring.equals("DK") || strSubstring.equals("NO")) {
                        return "IBM277";
                    }
                    if (strSubstring.equals("FI") || strSubstring.equals("SE")) {
                        return "IBM278";
                    }
                    if (strSubstring.equals("ROECE") || strSubstring.equals("YU")) {
                        return "IBM870";
                    }
                    if (strSubstring.equals("IT")) {
                        return "IBM280";
                    }
                    if (strSubstring.equals("ES")) {
                        return "IBM284";
                    }
                    if (strSubstring.equals("GB")) {
                        return "IBM285";
                    }
                    if (strSubstring.equals("FR")) {
                        return "IBM297";
                    }
                    if (strSubstring.equals("AR1")) {
                        return "IBM420";
                    }
                    if (strSubstring.equals("AR2")) {
                        return "IBM918";
                    }
                    if (strSubstring.equals("HE")) {
                        return "IBM424";
                    }
                    if (strSubstring.equals("CH")) {
                        return "IBM500";
                    }
                    return strSubstring.equals("IS") ? "IBM871" : CS_EBCDIC_SUBSET;
                }
            } else if (cCharAt3 == 'S') {
                if (StringUtil.equalEncodings(strSubstring2, CS_SHIFT_JIS)) {
                    return CS_SHIFT_JIS;
                }
            } else if (cCharAt3 == 'U') {
                if (strSubstring2.length() >= 2) {
                    cCharAt2 = strSubstring2.charAt(1);
                    if (cCharAt2 == 'C') {
                        if (StringUtil.equalEncodings(strSubstring2, "UCS-2")) {
                            return CS_UTF16;
                        }
                        if (StringUtil.equalEncodings(strSubstring2, "UCS-4")) {
                            return CS_UTF32;
                        }
                    } else if (cCharAt2 == 'N') {
                        if (z10) {
                            if (StringUtil.equalEncodings(strSubstring2, "Unicode")) {
                                return CS_UTF16;
                            }
                            if (StringUtil.equalEncodings(strSubstring2, "UnicodeAscii")) {
                                return CS_ISO_LATIN1;
                            }
                            if (StringUtil.equalEncodings(strSubstring2, "UnicodeAscii")) {
                                return CS_US_ASCII;
                            }
                        }
                    } else if (cCharAt2 != 'c') {
                        if (cCharAt2 != 'n') {
                            if (cCharAt2 == 'S') {
                                if (StringUtil.equalEncodings(strSubstring2, CS_US_ASCII)) {
                                    return CS_US_ASCII;
                                }
                            } else if (cCharAt2 == 'T') {
                                if (StringUtil.equalEncodings(strSubstring2, "UTF-8")) {
                                    return "UTF-8";
                                }
                                if (StringUtil.equalEncodings(strSubstring2, CS_UTF16BE)) {
                                    return CS_UTF16BE;
                                }
                                if (StringUtil.equalEncodings(strSubstring2, CS_UTF16LE)) {
                                    return CS_UTF16LE;
                                }
                                if (StringUtil.equalEncodings(strSubstring2, CS_UTF16)) {
                                    return CS_UTF16;
                                }
                                if (StringUtil.equalEncodings(strSubstring2, CS_UTF32BE)) {
                                    return CS_UTF32BE;
                                }
                                if (StringUtil.equalEncodings(strSubstring2, CS_UTF32LE)) {
                                    return CS_UTF32LE;
                                }
                                if (StringUtil.equalEncodings(strSubstring2, CS_UTF32)) {
                                    return CS_UTF32;
                                }
                                if (StringUtil.equalEncodings(strSubstring2, "UTF")) {
                                    return CS_UTF16;
                                }
                            } else if (cCharAt2 != 's') {
                                if (cCharAt2 == 't') {
                                    if (StringUtil.equalEncodings(strSubstring2, "UTF-8")) {
                                        return "UTF-8";
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, CS_UTF16BE)) {
                                        return CS_UTF16BE;
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, CS_UTF16LE)) {
                                        return CS_UTF16LE;
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, CS_UTF16)) {
                                        return CS_UTF16;
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, CS_UTF32BE)) {
                                        return CS_UTF32BE;
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, CS_UTF32LE)) {
                                        return CS_UTF32LE;
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, CS_UTF32)) {
                                        return CS_UTF32;
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, "UTF")) {
                                        return CS_UTF16;
                                    }
                                }
                            } else if (StringUtil.equalEncodings(strSubstring2, CS_US_ASCII)) {
                                return CS_US_ASCII;
                            }
                        } else if (z10) {
                            if (StringUtil.equalEncodings(strSubstring2, "Unicode")) {
                                return CS_UTF16;
                            }
                            if (StringUtil.equalEncodings(strSubstring2, "UnicodeAscii")) {
                                return CS_ISO_LATIN1;
                            }
                            if (StringUtil.equalEncodings(strSubstring2, "UnicodeAscii")) {
                                return CS_US_ASCII;
                            }
                        }
                    } else {
                        if (StringUtil.equalEncodings(strSubstring2, "UCS-2")) {
                            return CS_UTF16;
                        }
                        if (StringUtil.equalEncodings(strSubstring2, "UCS-4")) {
                            return CS_UTF32;
                        }
                    }
                }
            } else if (cCharAt3 != 'a') {
                if (cCharAt3 != 'c') {
                    if (cCharAt3 == 'e') {
                        if (!strSubstring2.startsWith("EBCDIC-CP-")) {
                        }
                        strSubstring = StringUtil.trimEncoding(strSubstring2, true).substring(8);
                        if (strSubstring.equals("US")) {
                        }
                        return CS_EBCDIC_SUBSET;
                    }
                    if (cCharAt3 != 's') {
                        if (cCharAt3 != 'u') {
                            if (cCharAt3 == 'I') {
                                if (!StringUtil.equalEncodings(strSubstring2, CS_ISO_LATIN1) || StringUtil.equalEncodings(strSubstring2, "ISO-Latin1")) {
                                    return CS_ISO_LATIN1;
                                }
                                if (!StringUtil.encodingStartsWith(strSubstring2, "ISO-10646")) {
                                    StringUtil.encodingStartsWith(strSubstring2, "IBM");
                                    return strSubstring2;
                                }
                                String strSubstring3 = strSubstring2.substring(strSubstring2.indexOf("10646") + 5);
                                if (StringUtil.equalEncodings(strSubstring3, "UCS-Basic")) {
                                    return CS_US_ASCII;
                                }
                                if (StringUtil.equalEncodings(strSubstring3, "Unicode-Latin1")) {
                                    return CS_ISO_LATIN1;
                                }
                                if (StringUtil.equalEncodings(strSubstring3, "UCS-2")) {
                                    return CS_UTF16;
                                }
                                if (StringUtil.equalEncodings(strSubstring3, "UCS-4")) {
                                    return CS_UTF32;
                                }
                                if (StringUtil.equalEncodings(strSubstring3, "UTF-1") || StringUtil.equalEncodings(strSubstring3, "J-1") || StringUtil.equalEncodings(strSubstring3, CS_US_ASCII)) {
                                    return CS_US_ASCII;
                                }
                            } else if (cCharAt3 == 'J') {
                                if (StringUtil.equalEncodings(strSubstring2, "JIS_Encoding")) {
                                    return CS_SHIFT_JIS;
                                }
                            } else {
                                if (cCharAt3 == 'i') {
                                    if (StringUtil.equalEncodings(strSubstring2, CS_ISO_LATIN1)) {
                                    }
                                    return CS_ISO_LATIN1;
                                }
                                if (cCharAt3 == 'j') {
                                    if (StringUtil.equalEncodings(strSubstring2, "JIS_Encoding")) {
                                        return CS_SHIFT_JIS;
                                    }
                                }
                            }
                        } else if (strSubstring2.length() >= 2) {
                            cCharAt2 = strSubstring2.charAt(1);
                            if (cCharAt2 == 'C') {
                                if (StringUtil.equalEncodings(strSubstring2, "UCS-2")) {
                                    return CS_UTF16;
                                }
                                if (StringUtil.equalEncodings(strSubstring2, "UCS-4")) {
                                    return CS_UTF32;
                                }
                            } else if (cCharAt2 == 'N') {
                                if (z10) {
                                    if (StringUtil.equalEncodings(strSubstring2, "Unicode")) {
                                        return CS_UTF16;
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, "UnicodeAscii")) {
                                        return CS_ISO_LATIN1;
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, "UnicodeAscii")) {
                                        return CS_US_ASCII;
                                    }
                                }
                            } else if (cCharAt2 != 'c') {
                                if (cCharAt2 != 'n') {
                                    if (cCharAt2 == 'S') {
                                        if (StringUtil.equalEncodings(strSubstring2, CS_US_ASCII)) {
                                            return CS_US_ASCII;
                                        }
                                    } else if (cCharAt2 == 'T') {
                                        if (StringUtil.equalEncodings(strSubstring2, "UTF-8")) {
                                            return "UTF-8";
                                        }
                                        if (StringUtil.equalEncodings(strSubstring2, CS_UTF16BE)) {
                                            return CS_UTF16BE;
                                        }
                                        if (StringUtil.equalEncodings(strSubstring2, CS_UTF16LE)) {
                                            return CS_UTF16LE;
                                        }
                                        if (StringUtil.equalEncodings(strSubstring2, CS_UTF16)) {
                                            return CS_UTF16;
                                        }
                                        if (StringUtil.equalEncodings(strSubstring2, CS_UTF32BE)) {
                                            return CS_UTF32BE;
                                        }
                                        if (StringUtil.equalEncodings(strSubstring2, CS_UTF32LE)) {
                                            return CS_UTF32LE;
                                        }
                                        if (StringUtil.equalEncodings(strSubstring2, CS_UTF32)) {
                                            return CS_UTF32;
                                        }
                                        if (StringUtil.equalEncodings(strSubstring2, "UTF")) {
                                            return CS_UTF16;
                                        }
                                    } else if (cCharAt2 != 's') {
                                        if (cCharAt2 == 't') {
                                            if (StringUtil.equalEncodings(strSubstring2, "UTF-8")) {
                                                return "UTF-8";
                                            }
                                            if (StringUtil.equalEncodings(strSubstring2, CS_UTF16BE)) {
                                                return CS_UTF16BE;
                                            }
                                            if (StringUtil.equalEncodings(strSubstring2, CS_UTF16LE)) {
                                                return CS_UTF16LE;
                                            }
                                            if (StringUtil.equalEncodings(strSubstring2, CS_UTF16)) {
                                                return CS_UTF16;
                                            }
                                            if (StringUtil.equalEncodings(strSubstring2, CS_UTF32BE)) {
                                                return CS_UTF32BE;
                                            }
                                            if (StringUtil.equalEncodings(strSubstring2, CS_UTF32LE)) {
                                                return CS_UTF32LE;
                                            }
                                            if (StringUtil.equalEncodings(strSubstring2, CS_UTF32)) {
                                                return CS_UTF32;
                                            }
                                            if (StringUtil.equalEncodings(strSubstring2, "UTF")) {
                                                return CS_UTF16;
                                            }
                                        }
                                    } else if (StringUtil.equalEncodings(strSubstring2, CS_US_ASCII)) {
                                        return CS_US_ASCII;
                                    }
                                } else if (z10) {
                                    if (StringUtil.equalEncodings(strSubstring2, "Unicode")) {
                                        return CS_UTF16;
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, "UnicodeAscii")) {
                                        return CS_ISO_LATIN1;
                                    }
                                    if (StringUtil.equalEncodings(strSubstring2, "UnicodeAscii")) {
                                        return CS_US_ASCII;
                                    }
                                }
                            } else {
                                if (StringUtil.equalEncodings(strSubstring2, "UCS-2")) {
                                    return CS_UTF16;
                                }
                                if (StringUtil.equalEncodings(strSubstring2, "UCS-4")) {
                                    return CS_UTF32;
                                }
                            }
                        }
                    } else if (StringUtil.equalEncodings(strSubstring2, CS_SHIFT_JIS)) {
                        return CS_SHIFT_JIS;
                    }
                } else {
                    if (StringUtil.encodingStartsWith(strSubstring2, "cp")) {
                        return "IBM" + StringUtil.trimEncoding(strSubstring2, true).substring(2);
                    }
                    if (StringUtil.encodingStartsWith(strSubstring2, "cs")) {
                        return StringUtil.trimEncoding(strSubstring2, true).substring(2);
                    }
                }
            } else if (StringUtil.equalEncodings(strSubstring2, "ASCII")) {
                return CS_US_ASCII;
            }
        }
        return strSubstring2;
    }
}
