package v5;

import d7.g0;
import d7.j0;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class y implements d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final x f35338a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.x f35339b = new d7.x(32);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f35340c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f35341d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f35342e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f35343f;

    public y(x xVar) {
        this.f35338a = xVar;
    }

    @Override // v5.d0
    public final void a(g0 g0Var, l5.j jVar, d0.c cVar) {
        this.f35338a.a(g0Var, jVar, cVar);
        this.f35343f = true;
    }

    @Override // v5.d0
    public final void b() {
        this.f35343f = true;
    }

    @Override // v5.d0
    public final void c(int i10, d7.x xVar) {
        boolean z10 = (i10 & 1) != 0;
        int iQ = z10 ? xVar.f21582b + xVar.q() : -1;
        if (this.f35343f) {
            if (!z10) {
                return;
            }
            this.f35343f = false;
            xVar.A(iQ);
            this.f35341d = 0;
        }
        while (xVar.a() > 0) {
            int i11 = this.f35341d;
            d7.x xVar2 = this.f35339b;
            if (i11 < 3) {
                if (i11 == 0) {
                    int iQ2 = xVar.q();
                    xVar.A(xVar.f21582b - 1);
                    if (iQ2 == 255) {
                        this.f35343f = true;
                        return;
                    }
                }
                int iMin = Math.min(xVar.a(), 3 - this.f35341d);
                xVar.c(this.f35341d, xVar2.f21581a, iMin);
                int i12 = this.f35341d + iMin;
                this.f35341d = i12;
                if (i12 == 3) {
                    xVar2.A(0);
                    xVar2.z(3);
                    xVar2.B(1);
                    int iQ3 = xVar2.q();
                    int iQ4 = xVar2.q();
                    this.f35342e = (iQ3 & 128) != 0;
                    int i13 = (((iQ3 & 15) << 8) | iQ4) + 3;
                    this.f35340c = i13;
                    byte[] bArr = xVar2.f21581a;
                    if (bArr.length < i13) {
                        xVar2.b(Math.min(4098, Math.max(i13, bArr.length * 2)));
                    }
                }
            } else {
                int iMin2 = Math.min(xVar.a(), this.f35340c - this.f35341d);
                xVar.c(this.f35341d, xVar2.f21581a, iMin2);
                int i14 = this.f35341d + iMin2;
                this.f35341d = i14;
                int i15 = this.f35340c;
                if (i14 != i15) {
                    continue;
                } else {
                    if (this.f35342e) {
                        byte[] bArr2 = xVar2.f21581a;
                        int i16 = -1;
                        for (int i17 = 0; i17 < i15; i17++) {
                            i16 = j0.f21524m[((i16 >>> 24) ^ (bArr2[i17] & 255)) & SnappyFramed.STREAM_IDENTIFIER_FLAG] ^ (i16 << 8);
                        }
                        int i18 = j0.f21513a;
                        if (i16 != 0) {
                            this.f35343f = true;
                            return;
                        }
                        xVar2.z(this.f35340c - 4);
                    } else {
                        xVar2.z(i15);
                    }
                    xVar2.A(0);
                    this.f35338a.c(xVar2);
                    this.f35341d = 0;
                }
            }
        }
    }
}
