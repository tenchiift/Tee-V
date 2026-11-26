package com.ctc.wstx.io;

import java.io.IOException;
import java.io.Writer;

/* JADX INFO: loaded from: classes.dex */
public final class TextEscaper {
    private TextEscaper() {
    }

    public static void outputDTDText(Writer writer, char[] cArr, int i10, int i11) throws IOException {
        int i12 = i11 + i10;
        do {
            char c10 = 0;
            int i13 = i10;
            while (i13 < i12 && (c10 = cArr[i13]) != '&' && c10 != '%' && c10 != '\"') {
                i13++;
            }
            int i14 = i13 - i10;
            if (i14 > 0) {
                writer.write(cArr, i10, i14);
            }
            if (i13 < i12) {
                if (c10 == '&') {
                    writer.write("&amp;");
                } else if (c10 == '%') {
                    writer.write("&#37;");
                } else if (c10 == '\"') {
                    writer.write("&#34;");
                }
            }
            i10 = i13 + 1;
        } while (i10 < i12);
    }

    public static void writeEscapedAttrValue(Writer writer, String str) throws IOException {
        int length = str.length();
        int i10 = 0;
        do {
            int i11 = i10;
            char cCharAt = 0;
            while (i11 < length && (cCharAt = str.charAt(i11)) != '<' && cCharAt != '&' && cCharAt != '\"') {
                i11++;
            }
            int i12 = i11 - i10;
            if (i12 > 0) {
                writer.write(str, i10, i12);
            }
            if (i11 < length) {
                if (cCharAt == '<') {
                    writer.write("&lt;");
                } else if (cCharAt == '&') {
                    writer.write("&amp;");
                } else if (cCharAt == '\"') {
                    writer.write("&quot;");
                }
            }
            i10 = i11 + 1;
        } while (i10 < length);
    }
}
