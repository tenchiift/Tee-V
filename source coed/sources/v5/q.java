package v5;

import com.google.android.exoplayer2.Format;

/* JADX INFO: loaded from: classes.dex */
public final class q implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d7.x f35281a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final e5.x.a f35282b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f35283c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public l5.w f35284d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f35285e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f35286f = 0;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35287g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f35288h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f35289i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f35290k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f35291l;

    public q(String str) {
        d7.x xVar = new d7.x(4);
        this.f35281a = xVar;
        xVar.f21581a[0] = -1;
        this.f35282b = new e5.x.a();
        this.f35291l = -9223372036854775807L;
        this.f35283c = str;
    }

    @Override // v5.j
    public final void b() {
        this.f35286f = 0;
        this.f35287g = 0;
        this.f35289i = false;
        this.f35291l = -9223372036854775807L;
    }

    @Override // v5.j
    public final void c(d7.x xVar) {
        d7.a.e(this.f35284d);
        while (xVar.a() > 0) {
            int i10 = this.f35286f;
            d7.x xVar2 = this.f35281a;
            if (i10 == 0) {
                byte[] bArr = xVar.f21581a;
                int i11 = xVar.f21582b;
                int i12 = xVar.f21583c;
                while (true) {
                    if (i11 >= i12) {
                        xVar.A(i12);
                        break;
                    }
                    byte b10 = bArr[i11];
                    boolean z10 = (b10 & 255) == 255;
                    boolean z11 = this.f35289i && (b10 & 224) == 224;
                    this.f35289i = z10;
                    if (z11) {
                        xVar.A(i11 + 1);
                        this.f35289i = false;
                        xVar2.f21581a[1] = bArr[i11];
                        this.f35287g = 2;
                        this.f35286f = 1;
                        break;
                    }
                    i11++;
                }
            } else if (i10 == 1) {
                int iMin = Math.min(xVar.a(), 4 - this.f35287g);
                xVar.c(this.f35287g, xVar2.f21581a, iMin);
                int i13 = this.f35287g + iMin;
                this.f35287g = i13;
                if (i13 >= 4) {
                    xVar2.A(0);
                    int iD = xVar2.d();
                    e5.x.a aVar = this.f35282b;
                    if (aVar.a(iD)) {
                        this.f35290k = aVar.f22333c;
                        if (!this.f35288h) {
                            long j = ((long) aVar.f22337g) * 1000000;
                            int i14 = aVar.f22334d;
                            this.j = j / ((long) i14);
                            Format.b bVar = new Format.b();
                            bVar.f9439a = this.f35285e;
                            bVar.f9448k = aVar.f22332b;
                            bVar.f9449l = 4096;
                            bVar.f9460x = aVar.f22335e;
                            bVar.f9461y = i14;
                            bVar.f9441c = this.f35283c;
                            this.f35284d.b(new Format(bVar));
                            this.f35288h = true;
                        }
                        xVar2.A(0);
                        this.f35284d.a(4, xVar2);
                        this.f35286f = 2;
                    } else {
                        this.f35287g = 0;
                        this.f35286f = 1;
                    }
                }
            } else {
                if (i10 != 2) {
                    throw new IllegalStateException();
                }
                int iMin2 = Math.min(xVar.a(), this.f35290k - this.f35287g);
                this.f35284d.a(iMin2, xVar);
                int i15 = this.f35287g + iMin2;
                this.f35287g = i15;
                int i16 = this.f35290k;
                if (i15 >= i16) {
                    long j10 = this.f35291l;
                    if (j10 != -9223372036854775807L) {
                        this.f35284d.d(j10, 1, i16, 0, null);
                        this.f35291l += this.j;
                    }
                    this.f35287g = 0;
                    this.f35286f = 0;
                }
            }
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        this.f35285e = cVar.f35087e;
        cVar.b();
        this.f35284d = jVar.b(cVar.f35086d, 1);
    }

    @Override // v5.j
    public final void e() {
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if (j != -9223372036854775807L) {
            this.f35291l = j;
        }
    }
}
