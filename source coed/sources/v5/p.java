package v5;

import c5.c1;
import com.google.android.exoplayer2.Format;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class p implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f35262a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.x f35263b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d7.w f35264c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public l5.w f35265d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f35266e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Format f35267f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f35268g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f35269h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f35270i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f35271k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f35272l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f35273m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f35274n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f35275o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f35276p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f35277q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f35278r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f35279s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f35280t;
    public String u;

    public p(String str) {
        this.f35262a = str;
        d7.x xVar = new d7.x(1024);
        this.f35263b = xVar;
        byte[] bArr = xVar.f21581a;
        this.f35264c = new d7.w(bArr, bArr.length);
        this.f35271k = -9223372036854775807L;
    }

    @Override // v5.j
    public final void b() {
        this.f35268g = 0;
        this.f35271k = -9223372036854775807L;
        this.f35272l = false;
    }

    @Override // v5.j
    public final void c(d7.x xVar) throws c1 {
        int iF;
        boolean zE;
        d7.a.e(this.f35265d);
        while (xVar.a() > 0) {
            int i10 = this.f35268g;
            if (i10 != 0) {
                if (i10 != 1) {
                    d7.x xVar2 = this.f35263b;
                    d7.w wVar = this.f35264c;
                    if (i10 == 2) {
                        int iQ = ((this.j & (-225)) << 8) | xVar.q();
                        this.f35270i = iQ;
                        if (iQ > xVar2.f21581a.length) {
                            xVar2.x(iQ);
                            byte[] bArr = xVar2.f21581a;
                            wVar.i(bArr.length, bArr);
                        }
                        this.f35269h = 0;
                        this.f35268g = 3;
                    } else {
                        if (i10 != 3) {
                            throw new IllegalStateException();
                        }
                        int iMin = Math.min(xVar.a(), this.f35270i - this.f35269h);
                        xVar.c(this.f35269h, wVar.f21577a, iMin);
                        int i11 = this.f35269h + iMin;
                        this.f35269h = i11;
                        if (i11 == this.f35270i) {
                            wVar.j(0);
                            if (wVar.e()) {
                                if (this.f35272l) {
                                }
                                this.f35268g = 0;
                            } else {
                                this.f35272l = true;
                                int iF2 = wVar.f(1);
                                int iF3 = iF2 == 1 ? wVar.f(1) : 0;
                                this.f35273m = iF3;
                                if (iF3 != 0) {
                                    throw c1.a(null, null);
                                }
                                if (iF2 == 1) {
                                    wVar.f((wVar.f(2) + 1) * 8);
                                }
                                if (!wVar.e()) {
                                    throw c1.a(null, null);
                                }
                                this.f35274n = wVar.f(6);
                                int iF4 = wVar.f(4);
                                int iF5 = wVar.f(3);
                                if (iF4 != 0 || iF5 != 0) {
                                    throw c1.a(null, null);
                                }
                                if (iF2 == 0) {
                                    int i12 = (wVar.f21578b * 8) + wVar.f21579c;
                                    int iB = wVar.b();
                                    e5.a.C0217a c0217aD = e5.a.d(wVar, true);
                                    this.u = c0217aD.f22133c;
                                    this.f35278r = c0217aD.f22131a;
                                    this.f35280t = c0217aD.f22132b;
                                    int iB2 = iB - wVar.b();
                                    wVar.j(i12);
                                    byte[] bArr2 = new byte[(iB2 + 7) / 8];
                                    wVar.g(iB2, bArr2);
                                    Format.b bVar = new Format.b();
                                    bVar.f9439a = this.f35266e;
                                    bVar.f9448k = "audio/mp4a-latm";
                                    bVar.f9446h = this.u;
                                    bVar.f9460x = this.f35280t;
                                    bVar.f9461y = this.f35278r;
                                    bVar.f9450m = Collections.singletonList(bArr2);
                                    bVar.f9441c = this.f35262a;
                                    Format format = new Format(bVar);
                                    if (!format.equals(this.f35267f)) {
                                        this.f35267f = format;
                                        this.f35279s = 1024000000 / ((long) format.f9438z);
                                        this.f35265d.b(format);
                                    }
                                } else {
                                    int iF6 = wVar.f((wVar.f(2) + 1) * 8);
                                    int iB3 = wVar.b();
                                    e5.a.C0217a c0217aD2 = e5.a.d(wVar, true);
                                    this.u = c0217aD2.f22133c;
                                    this.f35278r = c0217aD2.f22131a;
                                    this.f35280t = c0217aD2.f22132b;
                                    wVar.l(iF6 - (iB3 - wVar.b()));
                                }
                                int iF7 = wVar.f(3);
                                this.f35275o = iF7;
                                if (iF7 == 0) {
                                    wVar.l(8);
                                } else if (iF7 == 1) {
                                    wVar.l(9);
                                } else if (iF7 == 3 || iF7 == 4 || iF7 == 5) {
                                    wVar.l(6);
                                } else {
                                    if (iF7 != 6 && iF7 != 7) {
                                        throw new IllegalStateException();
                                    }
                                    wVar.l(1);
                                }
                                boolean zE2 = wVar.e();
                                this.f35276p = zE2;
                                this.f35277q = 0L;
                                if (zE2) {
                                    if (iF2 == 1) {
                                        this.f35277q = wVar.f((wVar.f(2) + 1) * 8);
                                    } else {
                                        do {
                                            zE = wVar.e();
                                            this.f35277q = (this.f35277q << 8) + ((long) wVar.f(8));
                                        } while (zE);
                                    }
                                }
                                if (wVar.e()) {
                                    wVar.l(8);
                                }
                            }
                            if (this.f35273m != 0) {
                                throw c1.a(null, null);
                            }
                            if (this.f35274n != 0) {
                                throw c1.a(null, null);
                            }
                            if (this.f35275o != 0) {
                                throw c1.a(null, null);
                            }
                            int i13 = 0;
                            do {
                                iF = wVar.f(8);
                                i13 += iF;
                            } while (iF == 255);
                            int i14 = (wVar.f21578b * 8) + wVar.f21579c;
                            if ((i14 & 7) == 0) {
                                xVar2.A(i14 >> 3);
                            } else {
                                wVar.g(i13 * 8, xVar2.f21581a);
                                xVar2.A(0);
                            }
                            this.f35265d.a(i13, xVar2);
                            long j = this.f35271k;
                            if (j != -9223372036854775807L) {
                                this.f35265d.d(j, 1, i13, 0, null);
                                this.f35271k += this.f35279s;
                            }
                            if (this.f35276p) {
                                wVar.l((int) this.f35277q);
                            }
                            this.f35268g = 0;
                        } else {
                            continue;
                        }
                    }
                } else {
                    int iQ2 = xVar.q();
                    if ((iQ2 & 224) == 224) {
                        this.j = iQ2;
                        this.f35268g = 2;
                    } else if (iQ2 != 86) {
                        this.f35268g = 0;
                    }
                }
            } else if (xVar.q() == 86) {
                this.f35268g = 1;
            }
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        this.f35265d = jVar.b(cVar.f35086d, 1);
        cVar.b();
        this.f35266e = cVar.f35087e;
    }

    @Override // v5.j
    public final void e() {
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if (j != -9223372036854775807L) {
            this.f35271k = j;
        }
    }
}
