package q5;

import d7.x;
import java.io.IOException;
import l5.e;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f31371a = new x(8);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f31372b;

    public final long a(e eVar) throws IOException {
        x xVar = this.f31371a;
        int i10 = 0;
        eVar.b(xVar.f21581a, 0, 1, false);
        int i11 = xVar.f21581a[0] & 255;
        if (i11 == 0) {
            return Long.MIN_VALUE;
        }
        int i12 = 128;
        int i13 = 0;
        while ((i11 & i12) == 0) {
            i12 >>= 1;
            i13++;
        }
        int i14 = i11 & (~i12);
        eVar.b(xVar.f21581a, 1, i13, false);
        while (i10 < i13) {
            i10++;
            i14 = (xVar.f21581a[i10] & 255) + (i14 << 8);
        }
        this.f31372b = i13 + 1 + this.f31372b;
        return i14;
    }
}
