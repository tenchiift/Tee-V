package a4;

import android.net.Uri;
import android.os.Trace;
import android.text.TextUtils;
import androidx.appcompat.widget.p;
import c7.l;
import cc.h;
import cc.r;
import d7.j0;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.OutputStreamWriter;
import java.net.MulticastSocket;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import uc.f;

/* JADX INFO: loaded from: classes.dex */
public final class c implements a {
    public static final void b(File file, List list) throws IOException {
        OutputStreamWriter outputStreamWriter = new OutputStreamWriter(new FileOutputStream(file), xc.a.f36811b);
        try {
            Iterator it = list.iterator();
            while (it.hasNext()) {
                outputStreamWriter.write((String) it.next());
                outputStreamWriter.write(10);
            }
            r rVar = r.f5602a;
            outputStreamWriter.close();
        } catch (Throwable th2) {
            try {
                throw th2;
            } catch (Throwable th3) {
                jd.a.c(outputStreamWriter, th2);
                throw th3;
            }
        }
    }

    public static void c(String str) {
        if (j0.f21513a >= 18) {
            Trace.beginSection(str);
        }
    }

    public static void d(Object obj, String str) {
        if (obj == null) {
            throw new NullPointerException(str);
        }
    }

    public static void e(int i10) {
        if (2 > i10 || i10 >= 37) {
            StringBuilder sbB = p.b(i10, "radix ", " was not in valid range ");
            sbB.append(new f(2, 36, 1));
            throw new IllegalArgumentException(sbB.toString());
        }
    }

    public static final void f(MulticastSocket multicastSocket) {
        if (multicastSocket != null) {
            multicastSocket.close();
        }
    }

    public static final double g(int i10, int i11, int i12, int i13, i3.f fVar) {
        double d10 = ((double) i12) / ((double) i10);
        double d11 = ((double) i13) / ((double) i11);
        int iOrdinal = fVar.ordinal();
        if (iOrdinal == 0) {
            return Math.max(d10, d11);
        }
        if (iOrdinal == 1) {
            return Math.min(d10, d11);
        }
        throw new h();
    }

    public static void h() {
        if (j0.f21513a >= 18) {
            Trace.endSection();
        }
    }

    public static final boolean i(char c10, char c11, boolean z10) {
        if (c10 == c11) {
            return true;
        }
        if (!z10) {
            return false;
        }
        char upperCase = Character.toUpperCase(c10);
        char upperCase2 = Character.toUpperCase(c11);
        return upperCase == upperCase2 || Character.toLowerCase(upperCase) == Character.toLowerCase(upperCase2);
    }

    public static l j(int i10) {
        int i11 = j0.f21513a;
        Locale locale = Locale.US;
        return new l(Uri.parse("rtp://0.0.0.0:" + i10));
    }

    public static int[] k(String str) {
        int iIndexOf;
        int[] iArr = new int[4];
        if (TextUtils.isEmpty(str)) {
            iArr[0] = -1;
            return iArr;
        }
        int length = str.length();
        int iIndexOf2 = str.indexOf(35);
        if (iIndexOf2 != -1) {
            length = iIndexOf2;
        }
        int iIndexOf3 = str.indexOf(63);
        if (iIndexOf3 == -1 || iIndexOf3 > length) {
            iIndexOf3 = length;
        }
        int iIndexOf4 = str.indexOf(47);
        if (iIndexOf4 == -1 || iIndexOf4 > iIndexOf3) {
            iIndexOf4 = iIndexOf3;
        }
        int iIndexOf5 = str.indexOf(58);
        if (iIndexOf5 > iIndexOf4) {
            iIndexOf5 = -1;
        }
        int i10 = iIndexOf5 + 2;
        if (i10 < iIndexOf3 && str.charAt(iIndexOf5 + 1) == '/' && str.charAt(i10) == '/') {
            iIndexOf = str.indexOf(47, iIndexOf5 + 3);
            if (iIndexOf == -1 || iIndexOf > iIndexOf3) {
                iIndexOf = iIndexOf3;
            }
        } else {
            iIndexOf = iIndexOf5 + 1;
        }
        iArr[0] = iIndexOf5;
        iArr[1] = iIndexOf;
        iArr[2] = iIndexOf3;
        iArr[3] = length;
        return iArr;
    }

    public static final boolean l(char c10) {
        return Character.isWhitespace(c10) || Character.isSpaceChar(c10);
    }

    public static String m(StringBuilder sb2, int i10, int i11) {
        int i12;
        int iLastIndexOf;
        if (i10 >= i11) {
            return sb2.toString();
        }
        if (sb2.charAt(i10) == '/') {
            i10++;
        }
        int i13 = i10;
        int i14 = i13;
        while (i13 <= i11) {
            if (i13 == i11) {
                i12 = i13;
            } else if (sb2.charAt(i13) == '/') {
                i12 = i13 + 1;
            } else {
                i13++;
            }
            int i15 = i14 + 1;
            if (i13 == i15 && sb2.charAt(i14) == '.') {
                sb2.delete(i14, i12);
                i11 -= i12 - i14;
            } else {
                if (i13 == i14 + 2 && sb2.charAt(i14) == '.' && sb2.charAt(i15) == '.') {
                    iLastIndexOf = sb2.lastIndexOf("/", i14 - 2) + 1;
                    int i16 = iLastIndexOf > i10 ? iLastIndexOf : i10;
                    sb2.delete(i16, i12);
                    i11 -= i12 - i16;
                } else {
                    iLastIndexOf = i13 + 1;
                }
                i14 = iLastIndexOf;
            }
            i13 = i14;
        }
        return sb2.toString();
    }

    public static String n(String str, String str2) {
        StringBuilder sb2 = new StringBuilder();
        if (str == null) {
            str = "";
        }
        if (str2 == null) {
            str2 = "";
        }
        int[] iArrK = k(str2);
        if (iArrK[0] != -1) {
            sb2.append(str2);
            m(sb2, iArrK[1], iArrK[2]);
            return sb2.toString();
        }
        int[] iArrK2 = k(str);
        if (iArrK[3] == 0) {
            sb2.append((CharSequence) str, 0, iArrK2[3]);
            sb2.append(str2);
            return sb2.toString();
        }
        int i10 = iArrK[2];
        if (i10 == 0) {
            sb2.append((CharSequence) str, 0, iArrK2[2]);
            sb2.append(str2);
            return sb2.toString();
        }
        int i11 = iArrK[1];
        if (i11 != 0) {
            int i12 = iArrK2[0] + 1;
            sb2.append((CharSequence) str, 0, i12);
            sb2.append(str2);
            return m(sb2, iArrK[1] + i12, i12 + iArrK[2]);
        }
        if (i11 != i10 && str2.charAt(i11) == '/') {
            sb2.append((CharSequence) str, 0, iArrK2[1]);
            sb2.append(str2);
            int i13 = iArrK2[1];
            return m(sb2, i13, iArrK[2] + i13);
        }
        int i14 = iArrK2[0] + 2;
        int i15 = iArrK2[1];
        if (i14 >= i15 || i15 != iArrK2[2]) {
            int iLastIndexOf = str.lastIndexOf(47, iArrK2[2] - 1);
            int i16 = iLastIndexOf == -1 ? iArrK2[1] : iLastIndexOf + 1;
            sb2.append((CharSequence) str, 0, i16);
            sb2.append(str2);
            return m(sb2, iArrK2[1], i16 + iArrK[2]);
        }
        sb2.append((CharSequence) str, 0, i15);
        sb2.append('/');
        sb2.append(str2);
        int i17 = iArrK2[1];
        return m(sb2, i17, iArrK[2] + i17 + 1);
    }

    public static Uri o(String str, String str2) {
        return Uri.parse(n(str, str2));
    }

    public static int p(int i10) {
        return (int) (((long) Integer.rotateLeft((int) (((long) i10) * (-862048943)), 15)) * 461845907);
    }

    public static String q(char c10, Locale locale) {
        String upperCase = String.valueOf(c10).toUpperCase(locale);
        if (upperCase.length() > 1) {
            if (c10 != 329) {
                return upperCase.charAt(0) + upperCase.substring(1).toLowerCase(Locale.ROOT);
            }
        } else if (upperCase.equals(String.valueOf(c10).toUpperCase(Locale.ROOT))) {
            return String.valueOf(Character.toTitleCase(c10));
        }
        return upperCase;
    }

    @Override // a4.a
    public long a() {
        return System.currentTimeMillis();
    }
}
