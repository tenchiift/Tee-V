package v5;

import com.google.android.exoplayer2.Format;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class b implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d7.w f35021a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.x f35022b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f35023c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public String f35024d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public l5.w f35025e;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35027g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f35028h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f35029i;
    public Format j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f35030k;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35026f = 0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f35031l = -9223372036854775807L;

    public b(String str) {
        byte[] bArr = new byte[128];
        this.f35021a = new d7.w(bArr, 128);
        this.f35022b = new d7.x(bArr);
        this.f35023c = str;
    }

    @Override // v5.j
    public final void b() {
        this.f35026f = 0;
        this.f35027g = 0;
        this.f35028h = false;
        this.f35031l = -9223372036854775807L;
    }

    @Override // v5.j
    public final void c(d7.x xVar) {
        d7.a.e(this.f35025e);
        while (xVar.a() > 0) {
            int i10 = this.f35026f;
            d7.x xVar2 = this.f35022b;
            if (i10 == 0) {
                while (xVar.a() > 0) {
                    if (this.f35028h) {
                        int iQ = xVar.q();
                        if (iQ == 119) {
                            this.f35028h = false;
                            this.f35026f = 1;
                            byte[] bArr = xVar2.f21581a;
                            bArr[0] = 11;
                            bArr[1] = 119;
                            this.f35027g = 2;
                            break;
                        }
                        this.f35028h = iQ == 11;
                    } else {
                        this.f35028h = xVar.q() == 11;
                    }
                }
            } else if (i10 == 1) {
                byte[] bArr2 = xVar2.f21581a;
                int iMin = Math.min(xVar.a(), 128 - this.f35027g);
                xVar.c(this.f35027g, bArr2, iMin);
                int i11 = this.f35027g + iMin;
                this.f35027g = i11;
                if (i11 == 128) {
                    d7.w wVar = this.f35021a;
                    wVar.j(0);
                    e5.b.a aVarB = e5.b.b(wVar);
                    String str = aVarB.f22160a;
                    int i12 = aVarB.f22161b;
                    int i13 = aVarB.f22162c;
                    Format format = this.j;
                    if (format == null || i13 != format.f9437y || i12 != format.f9438z || !j0.a(str, format.f9425l)) {
                        Format.b bVar = new Format.b();
                        bVar.f9439a = this.f35024d;
                        bVar.f9448k = str;
                        bVar.f9460x = i13;
                        bVar.f9461y = i12;
                        bVar.f9441c = this.f35023c;
                        Format format2 = new Format(bVar);
                        this.j = format2;
                        this.f35025e.b(format2);
                    }
                    this.f35030k = aVarB.f22163d;
                    this.f35029i = (((long) aVarB.f22164e) * 1000000) / ((long) this.j.f9438z);
                    xVar2.A(0);
                    this.f35025e.a(128, xVar2);
                    this.f35026f = 2;
                }
            } else if (i10 == 2) {
                int iMin2 = Math.min(xVar.a(), this.f35030k - this.f35027g);
                this.f35025e.a(iMin2, xVar);
                int i14 = this.f35027g + iMin2;
                this.f35027g = i14;
                int i15 = this.f35030k;
                if (i14 == i15) {
                    long j = this.f35031l;
                    if (j != -9223372036854775807L) {
                        this.f35025e.d(j, 1, i15, 0, null);
                        this.f35031l += this.f35029i;
                    }
                    this.f35026f = 0;
                }
            }
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        this.f35024d = cVar.f35087e;
        cVar.b();
        this.f35025e = jVar.b(cVar.f35086d, 1);
    }

    @Override // v5.j
    public final void e() {
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if (j != -9223372036854775807L) {
            this.f35031l = j;
        }
    }
}
