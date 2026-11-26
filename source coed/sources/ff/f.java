package ff;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.Charset;

/* JADX INFO: loaded from: classes.dex */
public final class f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final byte[] f22845a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final byte[] f22846b;

    static {
        Charset charset = xc.a.f36811b;
        f22845a = "\r\n".getBytes(charset);
        f22846b = "--".getBytes(charset);
    }

    public static final void a(StringBuilder sb2, String str) {
        sb2.append('\"');
        for (int i10 = 0; i10 < str.length(); i10++) {
            char cCharAt = str.charAt(i10);
            if (cCharAt == '\"' || cCharAt == '\\' || cCharAt == '\r') {
                for (int i11 = 0; i11 < str.length(); i11++) {
                    char cCharAt2 = str.charAt(i11);
                    if (cCharAt2 == '\"' || cCharAt2 == '\\' || cCharAt2 == '\r') {
                        sb2.append('\\');
                    }
                    sb2.append(cCharAt2);
                }
                sb2.append('\"');
            }
        }
        sb2.append(str);
        sb2.append('\"');
    }

    public static final int b(String str) {
        int i10 = 0;
        for (int i11 = 0; i11 < str.length(); i11++) {
            char cCharAt = str.charAt(i11);
            i10 += cCharAt <= 127 ? 1 : cCharAt <= 2047 ? 2 : 3;
        }
        return i10;
    }

    public static final void c(OutputStream outputStream, String str) throws IOException {
        int length = str.length();
        for (int i10 = 0; i10 < length; i10++) {
            char cCharAt = str.charAt(i10);
            if (cCharAt <= 127) {
                outputStream.write(cCharAt);
            } else if (cCharAt <= 2047) {
                outputStream.write((cCharAt >> 6) | 192);
                outputStream.write((cCharAt & '?') | 128);
            } else {
                outputStream.write((cCharAt >> '\f') | 224);
                outputStream.write(((cCharAt >> 6) & 63) | 128);
                outputStream.write((cCharAt & '?') | 128);
            }
        }
    }
}
