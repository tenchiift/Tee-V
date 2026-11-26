package v5;

import com.google.android.exoplayer2.Format;

/* JADX INFO: loaded from: classes.dex */
public final class d implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d7.w f35067a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.x f35068b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f35069c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f35070d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public l5.w f35071e;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f35075i;
    public Format j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f35076k;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35072f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35073g = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f35074h = false;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f35077l = -9223372036854775807L;

    public d(String str) {
        byte[] bArr = new byte[16];
        this.f35067a = new d7.w(bArr, 16);
        this.f35068b = new d7.x(bArr);
        this.f35069c = str;
    }

    @Override // v5.j
    public final void b() {
        this.f35072f = 0;
        this.f35073g = 0;
        this.f35074h = false;
        this.f35077l = -9223372036854775807L;
    }

    @Override // v5.j
    public final void c(d7.x xVar) {
        d7.a.e(this.f35071e);
        while (xVar.a() > 0) {
            int i10 = this.f35072f;
            d7.x xVar2 = this.f35068b;
            if (i10 == 0) {
                while (xVar.a() > 0) {
                    if (this.f35074h) {
                        int iQ = xVar.q();
                        this.f35074h = iQ == 172;
                        if (iQ == 64 || iQ == 65) {
                            boolean z10 = iQ == 65;
                            this.f35072f = 1;
                            byte[] bArr = xVar2.f21581a;
                            bArr[0] = -84;
                            bArr[1] = (byte) (z10 ? 65 : 64);
                            this.f35073g = 2;
                            break;
                        }
                    } else {
                        this.f35074h = xVar.q() == 172;
                    }
                }
            } else if (i10 == 1) {
                byte[] bArr2 = xVar2.f21581a;
                int iMin = Math.min(xVar.a(), 16 - this.f35073g);
                xVar.c(this.f35073g, bArr2, iMin);
                int i11 = this.f35073g + iMin;
                this.f35073g = i11;
                if (i11 == 16) {
                    d7.w wVar = this.f35067a;
                    wVar.j(0);
                    e5.c.a aVarB = e5.c.b(wVar);
                    int i12 = aVarB.f22180a;
                    Format format = this.j;
                    if (format == null || 2 != format.f9437y || i12 != format.f9438z || !"audio/ac4".equals(format.f9425l)) {
                        Format.b bVar = new Format.b();
                        bVar.f9439a = this.f35070d;
                        bVar.f9448k = "audio/ac4";
                        bVar.f9460x = 2;
                        bVar.f9461y = i12;
                        bVar.f9441c = this.f35069c;
                        Format format2 = new Format(bVar);
                        this.j = format2;
                        this.f35071e.b(format2);
                    }
                    this.f35076k = aVarB.f22181b;
                    this.f35075i = (((long) aVarB.f22182c) * 1000000) / ((long) this.j.f9438z);
                    xVar2.A(0);
                    this.f35071e.a(16, xVar2);
                    this.f35072f = 2;
                }
            } else if (i10 == 2) {
                int iMin2 = Math.min(xVar.a(), this.f35076k - this.f35073g);
                this.f35071e.a(iMin2, xVar);
                int i13 = this.f35073g + iMin2;
                this.f35073g = i13;
                int i14 = this.f35076k;
                if (i13 == i14) {
                    long j = this.f35077l;
                    if (j != -9223372036854775807L) {
                        this.f35071e.d(j, 1, i14, 0, null);
                        this.f35077l += this.f35075i;
                    }
                    this.f35072f = 0;
                }
            }
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        this.f35070d = cVar.f35087e;
        cVar.b();
        this.f35071e = jVar.b(cVar.f35086d, 1);
    }

    @Override // v5.j
    public final void e() {
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if (j != -9223372036854775807L) {
            this.f35077l = j;
        }
    }
}
