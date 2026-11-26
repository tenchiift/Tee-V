package v5;

import c5.c1;
import com.google.android.exoplayer2.Format;
import d7.j0;
import java.util.Arrays;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class f implements j {

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public static final byte[] f35101v = {73, 68, 51};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f35102a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f35105d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f35106e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public l5.w f35107f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public l5.w f35108g;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f35111k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f35112l;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f35115o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f35116p;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f35118r;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public l5.w f35120t;
    public long u;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.w f35103b = new d7.w(new byte[7], 7);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d7.x f35104c = new d7.x(Arrays.copyOf(f35101v, 10));

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f35109h = 0;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f35110i = 0;
    public int j = 256;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f35113m = -1;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int f35114n = -1;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f35117q = -9223372036854775807L;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f35119s = -9223372036854775807L;

    public f(boolean z10, String str) {
        this.f35102a = z10;
        this.f35105d = str;
    }

    @Override // v5.j
    public final void b() {
        this.f35119s = -9223372036854775807L;
        this.f35112l = false;
        this.f35109h = 0;
        this.f35110i = 0;
        this.j = 256;
    }

    /* JADX WARN: Code duplicated, block: B:61:0x01d5  */
    @Override // v5.j
    public final void c(d7.x xVar) throws c1 {
        int i10;
        int i11;
        int i12;
        this.f35107f.getClass();
        int i13 = j0.f21513a;
        while (xVar.a() > 0) {
            int i14 = this.f35109h;
            d7.x xVar2 = this.f35104c;
            int i15 = 0;
            d7.w wVar = this.f35103b;
            int i16 = 4;
            int i17 = 1;
            if (i14 == 0) {
                byte[] bArr = xVar.f21581a;
                int i18 = xVar.f21582b;
                int i19 = xVar.f21583c;
                while (true) {
                    if (i18 < i19) {
                        int i20 = i18 + 1;
                        byte b10 = bArr[i18];
                        int i21 = b10 & 255;
                        if (this.j == 512 && ((65280 | (((byte) i21) & 255)) & 65526) == 65520) {
                            if (!this.f35112l) {
                                int i22 = i18 - 1;
                                xVar.A(i18);
                                byte[] bArr2 = wVar.f21577a;
                                if (xVar.a() >= i17) {
                                    xVar.c(i15, bArr2, i17);
                                    wVar.j(i16);
                                    int iF = wVar.f(i17);
                                    int i23 = this.f35113m;
                                    if (i23 == -1 || iF == i23) {
                                        if (this.f35114n != -1) {
                                            byte[] bArr3 = wVar.f21577a;
                                            if (xVar.a() >= i17) {
                                                xVar.c(i15, bArr3, i17);
                                                wVar.j(2);
                                                i10 = 4;
                                                if (wVar.f(4) == this.f35114n) {
                                                    xVar.A(i20);
                                                }
                                            }
                                        } else {
                                            i10 = 4;
                                        }
                                        byte[] bArr4 = wVar.f21577a;
                                        if (xVar.a() >= i10) {
                                            xVar.c(i15, bArr4, i10);
                                            wVar.j(14);
                                            int iF2 = wVar.f(13);
                                            if (iF2 >= 7) {
                                                byte[] bArr5 = xVar.f21581a;
                                                int i24 = xVar.f21583c;
                                                int i25 = i22 + iF2;
                                                if (i25 < i24) {
                                                    byte b11 = bArr5[i25];
                                                    if (b11 == -1) {
                                                        int i26 = i25 + 1;
                                                        if (i26 != i24) {
                                                            byte b12 = bArr5[i26];
                                                            if (((65280 | (b12 & 255)) & 65526) == 65520 && ((b12 & 8) >> 3) == iF) {
                                                            }
                                                        }
                                                    } else if (b11 == 73 && ((i11 = i25 + 1) == i24 || (bArr5[i11] == 68 && ((i12 = i25 + 2) == i24 || bArr5[i12] == 51)))) {
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            this.f35115o = (b10 & 8) >> 3;
                            this.f35111k = (b10 & 1) == 0;
                            if (this.f35112l) {
                                this.f35109h = 3;
                                this.f35110i = 0;
                            } else {
                                this.f35109h = 1;
                                this.f35110i = 0;
                            }
                            xVar.A(i20);
                        }
                        int i27 = this.j;
                        int i28 = i21 | i27;
                        if (i28 == 329) {
                            this.j = 768;
                        } else if (i28 == 511) {
                            this.j = 512;
                        } else if (i28 == 836) {
                            this.j = 1024;
                        } else if (i28 != 1075) {
                            if (i27 != 256) {
                                this.j = 256;
                            }
                            i15 = 0;
                            i16 = 4;
                            i17 = 1;
                        } else {
                            this.f35109h = 2;
                            this.f35110i = 3;
                            this.f35118r = 0;
                            xVar2.A(0);
                            xVar.A(i20);
                        }
                        i18 = i20;
                        i15 = 0;
                        i16 = 4;
                        i17 = 1;
                    } else {
                        xVar.A(i18);
                    }
                }
            } else if (i14 != 1) {
                if (i14 == 2) {
                    byte[] bArr6 = xVar2.f21581a;
                    int iMin = Math.min(xVar.a(), 10 - this.f35110i);
                    xVar.c(this.f35110i, bArr6, iMin);
                    int i29 = this.f35110i + iMin;
                    this.f35110i = i29;
                    if (i29 == 10) {
                        this.f35108g.a(10, xVar2);
                        xVar2.A(6);
                        l5.w wVar2 = this.f35108g;
                        int iP = xVar2.p() + 10;
                        this.f35109h = 4;
                        this.f35110i = 10;
                        this.f35120t = wVar2;
                        this.u = 0L;
                        this.f35118r = iP;
                    }
                } else if (i14 == 3) {
                    int i30 = this.f35111k ? 7 : 5;
                    byte[] bArr7 = wVar.f21577a;
                    int iMin2 = Math.min(xVar.a(), i30 - this.f35110i);
                    xVar.c(this.f35110i, bArr7, iMin2);
                    int i31 = this.f35110i + iMin2;
                    this.f35110i = i31;
                    if (i31 == i30) {
                        wVar.j(0);
                        if (this.f35116p) {
                            wVar.l(10);
                        } else {
                            int iF3 = wVar.f(2) + 1;
                            if (iF3 != 2) {
                                d7.p.f("AdtsReader", "Detected audio object type: " + iF3 + ", but assuming AAC LC.");
                                iF3 = 2;
                            }
                            wVar.l(5);
                            byte[] bArrB = e5.a.b(iF3, this.f35114n, wVar.f(3));
                            e5.a.C0217a c0217aD = e5.a.d(new d7.w(bArrB, 2), false);
                            Format.b bVar = new Format.b();
                            bVar.f9439a = this.f35106e;
                            bVar.f9448k = "audio/mp4a-latm";
                            bVar.f9446h = c0217aD.f22133c;
                            bVar.f9460x = c0217aD.f22132b;
                            bVar.f9461y = c0217aD.f22131a;
                            bVar.f9450m = Collections.singletonList(bArrB);
                            bVar.f9441c = this.f35105d;
                            Format format = new Format(bVar);
                            this.f35117q = 1024000000 / ((long) format.f9438z);
                            this.f35107f.b(format);
                            this.f35116p = true;
                        }
                        wVar.l(4);
                        int iF4 = wVar.f(13);
                        int i32 = iF4 - 7;
                        if (this.f35111k) {
                            i32 = iF4 - 9;
                        }
                        l5.w wVar3 = this.f35107f;
                        long j = this.f35117q;
                        this.f35109h = 4;
                        this.f35110i = 0;
                        this.f35120t = wVar3;
                        this.u = j;
                        this.f35118r = i32;
                    }
                } else {
                    if (i14 != 4) {
                        throw new IllegalStateException();
                    }
                    int iMin3 = Math.min(xVar.a(), this.f35118r - this.f35110i);
                    this.f35120t.a(iMin3, xVar);
                    int i33 = this.f35110i + iMin3;
                    this.f35110i = i33;
                    int i34 = this.f35118r;
                    if (i33 == i34) {
                        long j10 = this.f35119s;
                        if (j10 != -9223372036854775807L) {
                            this.f35120t.d(j10, 1, i34, 0, null);
                            this.f35119s += this.u;
                        }
                        this.f35109h = 0;
                        this.f35110i = 0;
                        this.j = 256;
                    }
                }
            } else if (xVar.a() != 0) {
                wVar.f21577a[0] = xVar.f21581a[xVar.f21582b];
                wVar.j(2);
                int iF5 = wVar.f(4);
                int i35 = this.f35114n;
                if (i35 == -1 || iF5 == i35) {
                    if (!this.f35112l) {
                        this.f35112l = true;
                        this.f35113m = this.f35115o;
                        this.f35114n = iF5;
                    }
                    this.f35109h = 3;
                    this.f35110i = 0;
                } else {
                    this.f35112l = false;
                    this.f35109h = 0;
                    this.f35110i = 0;
                    this.j = 256;
                }
            }
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        this.f35106e = cVar.f35087e;
        cVar.b();
        l5.w wVarB = jVar.b(cVar.f35086d, 1);
        this.f35107f = wVarB;
        this.f35120t = wVarB;
        if (!this.f35102a) {
            this.f35108g = new l5.g();
            return;
        }
        cVar.a();
        cVar.b();
        l5.w wVarB2 = jVar.b(cVar.f35086d, 5);
        this.f35108g = wVarB2;
        Format.b bVar = new Format.b();
        cVar.b();
        bVar.f9439a = cVar.f35087e;
        bVar.f9448k = "application/id3";
        wVarB2.b(new Format(bVar));
    }

    @Override // v5.j
    public final void e() {
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if (j != -9223372036854775807L) {
            this.f35119s = j;
        }
    }
}
