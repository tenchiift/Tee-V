package e7;

import c5.c1;
import d7.t;
import d7.x;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<byte[]> f22371a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f22372b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f22373c;

    public c(List<byte[]> list, int i10, String str) {
        this.f22371a = list;
        this.f22372b = i10;
        this.f22373c = str;
    }

    public static c a(x xVar) throws c1 {
        try {
            xVar.B(21);
            int iQ = xVar.q() & 3;
            int iQ2 = xVar.q();
            int i10 = xVar.f21582b;
            int i11 = 0;
            for (int i12 = 0; i12 < iQ2; i12++) {
                xVar.B(1);
                int iV = xVar.v();
                for (int i13 = 0; i13 < iV; i13++) {
                    int iV2 = xVar.v();
                    i11 += iV2 + 4;
                    xVar.B(iV2);
                }
            }
            xVar.A(i10);
            byte[] bArr = new byte[i11];
            String strB = null;
            int i14 = 0;
            for (int i15 = 0; i15 < iQ2; i15++) {
                int iQ3 = xVar.q() & 127;
                int iV3 = xVar.v();
                for (int i16 = 0; i16 < iV3; i16++) {
                    int iV4 = xVar.v();
                    System.arraycopy(t.f21552a, 0, bArr, i14, 4);
                    int i17 = i14 + 4;
                    System.arraycopy(xVar.f21581a, xVar.f21582b, bArr, i17, iV4);
                    if (iQ3 == 33 && i16 == 0) {
                        strB = d7.c.b(new b5.l(bArr, i17, i17 + iV4));
                    }
                    i14 = i17 + iV4;
                    xVar.B(iV4);
                }
            }
            return new c(i11 == 0 ? null : Collections.singletonList(bArr), iQ + 1, strB);
        } catch (ArrayIndexOutOfBoundsException e10) {
            throw c1.a(e10, "Error parsing HEVC config");
        }
    }
}
