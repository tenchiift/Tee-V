package a7;

import d7.x;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final Pattern f413c = Pattern.compile("\\[voice=\"([^\"]*)\"\\]");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final Pattern f414d = Pattern.compile("^((?:[0-9]*\\.)?[0-9]+)(px|em|%)$");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f415a = new x();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final StringBuilder f416b = new StringBuilder();

    public static String a(x xVar, StringBuilder sb2) {
        boolean z10 = false;
        sb2.setLength(0);
        int i10 = xVar.f21582b;
        int i11 = xVar.f21583c;
        while (i10 < i11 && !z10) {
            char c10 = (char) xVar.f21581a[i10];
            if ((c10 < 'A' || c10 > 'Z') && ((c10 < 'a' || c10 > 'z') && !((c10 >= '0' && c10 <= '9') || c10 == '#' || c10 == '-' || c10 == '.' || c10 == '_'))) {
                z10 = true;
            } else {
                i10++;
                sb2.append(c10);
            }
        }
        xVar.B(i10 - xVar.f21582b);
        return sb2.toString();
    }

    public static String b(x xVar, StringBuilder sb2) {
        c(xVar);
        if (xVar.a() == 0) {
            return null;
        }
        String strA = a(xVar, sb2);
        if (!"".equals(strA)) {
            return strA;
        }
        return "" + ((char) xVar.q());
    }

    public static void c(x xVar) {
        while (true) {
            boolean z10 = true;
            while (true) {
                if (xVar.a() <= 0 || !z10) {
                    return;
                }
                int i10 = xVar.f21582b;
                byte[] bArr = xVar.f21581a;
                byte b10 = bArr[i10];
                char c10 = (char) b10;
                if (c10 == '\t' || c10 == '\n' || c10 == '\f' || c10 == '\r' || c10 == ' ') {
                    xVar.B(1);
                    break;
                }
                int i11 = xVar.f21583c;
                int i12 = i10 + 2;
                if (i12 <= i11) {
                    int i13 = i10 + 1;
                    if (b10 == 47 && bArr[i13] == 42) {
                        while (true) {
                            int i14 = i12 + 1;
                            if (i14 >= i11) {
                                break;
                            }
                            if (((char) bArr[i12]) == '*' && ((char) bArr[i14]) == '/') {
                                i12 += 2;
                                i11 = i12;
                            } else {
                                i12 = i14;
                            }
                        }
                        xVar.B(i11 - xVar.f21582b);
                        break;
                    }
                }
                z10 = false;
            }
        }
    }
}
