package ve;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f35484a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f35485b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f35486c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f35487d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f35488e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35489f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35490g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f35491h = 0;

    public d(int i10, qe.a aVar) {
        this.f35485b = i10;
        this.f35484a = aVar.a(i10);
    }

    public final void a(int i10, int i11) throws IOException {
        int i12;
        if (i10 < 0 || i10 >= this.f35488e) {
            throw new qe.f();
        }
        int iMin = Math.min(this.f35489f - this.f35487d, i11);
        this.f35490g = i11 - iMin;
        this.f35491h = i10;
        int i13 = (this.f35487d - i10) - 1;
        byte[] bArr = this.f35484a;
        if (i13 < 0) {
            int i14 = this.f35485b;
            int i15 = i13 + i14;
            int iMin2 = Math.min(i14 - i15, iMin);
            System.arraycopy(bArr, i15, bArr, this.f35487d, iMin2);
            this.f35487d += iMin2;
            iMin -= iMin2;
            if (iMin == 0) {
                return;
            } else {
                i13 = 0;
            }
        }
        do {
            int iMin3 = Math.min(iMin, this.f35487d - i13);
            System.arraycopy(bArr, i13, bArr, this.f35487d, iMin3);
            i12 = this.f35487d + iMin3;
            this.f35487d = i12;
            iMin -= iMin3;
        } while (iMin > 0);
        if (this.f35488e < i12) {
            this.f35488e = i12;
        }
    }
}
