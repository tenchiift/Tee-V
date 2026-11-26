package v5;

import c5.c1;
import d7.g0;

/* JADX INFO: loaded from: classes.dex */
public final class t implements d0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final j f35300a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.w f35301b = new d7.w(new byte[10], 10);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f35302c = 0;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f35303d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public g0 f35304e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f35305f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f35306g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f35307h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f35308i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f35309k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f35310l;

    public t(j jVar) {
        this.f35300a = jVar;
    }

    @Override // v5.d0
    public final void a(g0 g0Var, l5.j jVar, d0.c cVar) {
        this.f35304e = g0Var;
        this.f35300a.d(jVar, cVar);
    }

    @Override // v5.d0
    public final void b() {
        this.f35302c = 0;
        this.f35303d = 0;
        this.f35307h = false;
        this.f35300a.b();
    }

    @Override // v5.d0
    public final void c(int i10, d7.x xVar) throws c1 {
        int i11;
        d7.a.e(this.f35304e);
        int i12 = i10 & 1;
        j jVar = this.f35300a;
        int i13 = 2;
        int i14 = 0;
        if (i12 != 0) {
            int i15 = this.f35302c;
            if (i15 != 0 && i15 != 1) {
                if (i15 == 2) {
                    d7.p.f("PesReader", "Unexpected start indicator reading extended header");
                } else {
                    if (i15 != 3) {
                        throw new IllegalStateException();
                    }
                    if (this.j != -1) {
                        d7.p.f("PesReader", "Unexpected start indicator: expected " + this.j + " more bytes");
                    }
                    jVar.e();
                }
            }
            this.f35302c = 1;
            this.f35303d = 0;
        }
        int i16 = i10;
        while (xVar.a() > 0) {
            int i17 = this.f35302c;
            if (i17 != 0) {
                d7.w wVar = this.f35301b;
                if (i17 != 1) {
                    if (i17 == i13) {
                        if (d(xVar, wVar.f21577a, Math.min(10, this.f35308i)) && d(xVar, null, this.f35308i)) {
                            wVar.j(i14);
                            this.f35310l = -9223372036854775807L;
                            if (this.f35305f) {
                                wVar.l(4);
                                long jF = ((long) wVar.f(3)) << 30;
                                wVar.l(1);
                                long jF2 = ((long) (wVar.f(15) << 15)) | jF;
                                wVar.l(1);
                                long jF3 = jF2 | ((long) wVar.f(15));
                                wVar.l(1);
                                if (!this.f35307h && this.f35306g) {
                                    wVar.l(4);
                                    long jF4 = ((long) wVar.f(3)) << 30;
                                    wVar.l(1);
                                    long jF5 = jF4 | ((long) (wVar.f(15) << 15));
                                    wVar.l(1);
                                    long jF6 = jF5 | ((long) wVar.f(15));
                                    wVar.l(1);
                                    this.f35304e.b(jF6);
                                    this.f35307h = true;
                                }
                                this.f35310l = this.f35304e.b(jF3);
                            }
                            i16 |= this.f35309k ? 4 : 0;
                            jVar.f(i16, this.f35310l);
                            this.f35302c = 3;
                            this.f35303d = 0;
                        }
                    } else {
                        if (i17 != 3) {
                            throw new IllegalStateException();
                        }
                        int iA = xVar.a();
                        int i18 = this.j;
                        int i19 = i18 == -1 ? 0 : iA - i18;
                        if (i19 > 0) {
                            iA -= i19;
                            xVar.z(xVar.f21582b + iA);
                        }
                        jVar.c(xVar);
                        int i20 = this.j;
                        if (i20 != -1) {
                            int i21 = i20 - iA;
                            this.j = i21;
                            if (i21 == 0) {
                                jVar.e();
                                this.f35302c = 1;
                                this.f35303d = i14;
                            }
                        }
                    }
                } else if (d(xVar, wVar.f21577a, 9)) {
                    wVar.j(0);
                    int iF = wVar.f(24);
                    if (iF != 1) {
                        a9.b.e(iF, "Unexpected start code prefix: ", "PesReader");
                        this.j = -1;
                        i11 = 0;
                    } else {
                        wVar.l(8);
                        int iF2 = wVar.f(16);
                        wVar.l(5);
                        this.f35309k = wVar.e();
                        wVar.l(2);
                        this.f35305f = wVar.e();
                        this.f35306g = wVar.e();
                        wVar.l(6);
                        int iF3 = wVar.f(8);
                        this.f35308i = iF3;
                        if (iF2 == 0) {
                            this.j = -1;
                        } else {
                            int i22 = (iF2 - 3) - iF3;
                            this.j = i22;
                            if (i22 < 0) {
                                d7.p.f("PesReader", "Found negative packet payload size: " + this.j);
                                this.j = -1;
                            }
                        }
                        i11 = 2;
                    }
                    this.f35302c = i11;
                    this.f35303d = 0;
                }
            } else {
                xVar.B(xVar.a());
            }
            i13 = 2;
            i14 = 0;
        }
    }

    public final boolean d(d7.x xVar, byte[] bArr, int i10) {
        int iMin = Math.min(xVar.a(), i10 - this.f35303d);
        if (iMin <= 0) {
            return true;
        }
        if (bArr == null) {
            xVar.B(iMin);
        } else {
            xVar.c(this.f35303d, bArr, iMin);
        }
        int i11 = this.f35303d + iMin;
        this.f35303d = i11;
        return i11 == i10;
    }
}
