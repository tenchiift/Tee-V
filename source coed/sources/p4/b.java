package p4;

import b5.m;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final m f30792a = new m(8);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f30793b;

    public final long a(i4.b bVar) throws InterruptedException, IOException {
        m mVar = this.f30792a;
        int i10 = 0;
        bVar.b(mVar.f4523a, 0, 1, false);
        int i11 = mVar.f4523a[0] & 255;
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
        bVar.b(mVar.f4523a, 1, i13, false);
        while (i10 < i13) {
            i10++;
            i14 = (mVar.f4523a[i10] & 255) + (i14 << 8);
        }
        this.f30793b = i13 + 1 + this.f30793b;
        return i14;
    }
}
