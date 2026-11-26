package xc;

import androidx.appcompat.widget.p;
import androidx.appcompat.widget.z;
import androidx.mediarouter.media.x;

/* JADX INFO: loaded from: classes3.dex */
public class l extends k {
    public static String p(char[] cArr, int i10, int i11) {
        dc.d.a aVar = dc.d.Companion;
        int length = cArr.length;
        aVar.getClass();
        if (i10 < 0 || i11 > length) {
            StringBuilder sbF = z.f("startIndex: ", i10, ", endIndex: ", i11, ", size: ");
            sbF.append(length);
            throw new IndexOutOfBoundsException(sbF.toString());
        }
        if (i10 <= i11) {
            return new String(cArr, i10, i11 - i10);
        }
        throw new IllegalArgumentException(p.a(i10, "startIndex: ", i11, " > endIndex: "));
    }

    public static boolean q(String str, String str2, boolean z10) {
        return !z10 ? str.endsWith(str2) : str.regionMatches(true, str.length() - str2.length(), str2, 0, str2.length());
    }

    public static boolean r(String str, String str2) {
        if (str == null) {
            return str2 == null;
        }
        return str.equalsIgnoreCase(str2);
    }

    public static String s(int i10, String str) {
        if (i10 < 0) {
            throw new IllegalArgumentException(("Count 'n' must be non-negative, but was " + i10 + '.').toString());
        }
        if (i10 == 0) {
            return "";
        }
        int i11 = 1;
        if (i10 == 1) {
            return str.toString();
        }
        int length = str.length();
        if (length == 0) {
            return "";
        }
        if (length != 1) {
            StringBuilder sb2 = new StringBuilder(str.length() * i10);
            if (1 <= i10) {
                while (true) {
                    sb2.append((CharSequence) str);
                    if (i11 == i10) {
                        break;
                    }
                    i11++;
                }
            }
            return sb2.toString();
        }
        char cCharAt = str.charAt(0);
        char[] cArr = new char[i10];
        for (int i12 = 0; i12 < i10; i12++) {
            cArr[i12] = cCharAt;
        }
        return new String(cArr);
    }

    public static String t(String str, String str2, String str3, boolean z10) {
        int i10 = 0;
        int iE = n.E(str, str2, 0, z10);
        if (iE < 0) {
            return str;
        }
        int length = str2.length();
        int i11 = length >= 1 ? length : 1;
        int length2 = str3.length() + (str.length() - length);
        if (length2 < 0) {
            throw new OutOfMemoryError();
        }
        StringBuilder sb2 = new StringBuilder(length2);
        do {
            sb2.append((CharSequence) str, i10, iE);
            sb2.append(str3);
            i10 = iE + length;
            if (iE >= str.length()) {
                break;
            }
            iE = n.E(str, str2, iE + i11, z10);
        } while (iE > 0);
        sb2.append((CharSequence) str, i10, str.length());
        return sb2.toString();
    }

    public static String u(String str, String str2, String str3, boolean z10) {
        int iH = n.H(str, str2, 0, z10, 2);
        if (iH < 0) {
            return str;
        }
        int length = str2.length() + iH;
        if (length < iH) {
            throw new IndexOutOfBoundsException(x.c("End index (", length, ") is less than start index (", iH, ")."));
        }
        StringBuilder sb2 = new StringBuilder();
        sb2.append((CharSequence) str, 0, iH);
        sb2.append((CharSequence) str3);
        sb2.append((CharSequence) str, length, str.length());
        return sb2.toString();
    }

    public static boolean v(String str, int i10, String str2, boolean z10) {
        if (!z10) {
            return str.startsWith(str2, i10);
        }
        int length = str2.length();
        return !z10 ? str.regionMatches(i10, str2, 0, length) : str.regionMatches(z10, i10, str2, 0, length);
    }

    public static boolean w(String str, String str2, boolean z10) {
        if (!z10) {
            return str.startsWith(str2);
        }
        int length = str2.length();
        return !z10 ? str.regionMatches(0, str2, 0, length) : str.regionMatches(z10, 0, str2, 0, length);
    }
}
