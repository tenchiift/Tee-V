package we;

import java.io.IOException;
import java.lang.reflect.Array;

/* JADX INFO: loaded from: classes.dex */
public abstract class c extends we.a {
    public int A;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final xe.b f36358m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final ve.e f36359n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final b f36360o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final a f36361p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final a f36362q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final int f36363r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f36364s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f36365t;
    public final int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final int[][] f36366v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final int[][] f36367w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final int[] f36368x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f36369y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public int f36370z;

    public class a extends we.a.AbstractC0382a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final int[] f36371e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final int[][] f36372f;

        public a(int i10, int i11) {
            int i12 = 1 << i10;
            this.f36371e = new int[i12];
            this.f36372f = (int[][]) Array.newInstance((Class<?>) Integer.TYPE, i12, Math.max(i11 - 1, 16));
        }

        @Override // we.a.AbstractC0382a
        public final void a() {
            super.a();
            int i10 = 0;
            while (true) {
                int[] iArr = this.f36371e;
                if (i10 >= iArr.length) {
                    return;
                }
                iArr[i10] = 0;
                i10++;
            }
        }

        public final void b(int i10, int i11) throws IOException {
            xe.b bVar = c.this.f36358m;
            int i12 = i10 - 2;
            short[] sArr = this.f36342a;
            if (i12 < 8) {
                bVar.s(sArr, 0, 0);
                bVar.t(this.f36343b[i11], i12);
            } else {
                bVar.s(sArr, 0, 1);
                int i13 = i10 - 10;
                if (i13 < 8) {
                    bVar.s(sArr, 1, 0);
                    bVar.t(this.f36344c[i11], i13);
                } else {
                    bVar.s(sArr, 1, 1);
                    bVar.t(this.f36345d, i10 - 18);
                }
            }
            int[] iArr = this.f36371e;
            iArr[i11] = iArr[i11] - 1;
        }

        public final void c() {
            int[][] iArr;
            int i10 = 0;
            while (true) {
                int[] iArr2 = this.f36371e;
                if (i10 >= iArr2.length) {
                    return;
                }
                if (iArr2[i10] <= 0) {
                    iArr2[i10] = 32;
                    short[] sArr = this.f36342a;
                    int iU = xe.b.u(sArr[0], 0);
                    int i11 = 0;
                    while (true) {
                        iArr = this.f36372f;
                        if (i11 >= 8) {
                            break;
                        }
                        iArr[i10][i11] = xe.b.v(this.f36343b[i10], i11) + iU;
                        i11++;
                    }
                    int iU2 = xe.b.u(sArr[0], 1);
                    int iU3 = xe.b.u(sArr[1], 0);
                    while (i11 < 16) {
                        iArr[i10][i11] = xe.b.v(this.f36344c[i10], i11 - 8) + iU2 + iU3;
                        i11++;
                    }
                    int iU4 = xe.b.u(sArr[1], 1);
                    while (true) {
                        int[] iArr3 = iArr[i10];
                        if (i11 < iArr3.length) {
                            iArr3[i11] = xe.b.v(this.f36345d, i11 - 16) + iU2 + iU4;
                            i11++;
                        }
                    }
                }
                i10++;
            }
        }
    }

    public class b extends we.a.b {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final a[] f36374c;

        public class a extends we.a.b.AbstractC0383a {
            public a() {
            }

            public final void a() throws IOException {
                c cVar = c.this;
                int i10 = 256;
                int iB = cVar.f36359n.b(cVar.f36370z) | 256;
                int i11 = cVar.f36333c.f36386a;
                short[] sArr = this.f36348a;
                if (i11 < 7) {
                    do {
                        cVar.f36358m.s(sArr, iB >>> 8, (iB >>> 7) & 1);
                        iB <<= 1;
                    } while (iB < 65536);
                } else {
                    int iB2 = cVar.f36359n.b(cVar.f36332b[0] + 1 + cVar.f36370z);
                    do {
                        iB2 <<= 1;
                        cVar.f36358m.s(sArr, (iB2 & i10) + i10 + (iB >>> 8), (iB >>> 7) & 1);
                        iB <<= 1;
                        i10 &= ~(iB2 ^ iB);
                    } while (iB < 65536);
                }
                cVar.f36333c.b();
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public b(int i10) {
            super(i10, 0);
            int i11 = 0;
            this.f36374c = new a[1 << i10];
            while (true) {
                a[] aVarArr = this.f36374c;
                if (i11 >= aVarArr.length) {
                    return;
                }
                aVarArr[i11] = new a();
                i11++;
            }
        }

        public final int b(int i10, int i11, int i12, int i13, g gVar) {
            c cVar = c.this;
            int iU = 0;
            int iU2 = xe.b.u(cVar.f36334d[gVar.f36386a][cVar.f36331a & i13], 0);
            int iA = a(i12, i13);
            int i14 = gVar.f36386a;
            int i15 = 256;
            a[] aVarArr = this.f36374c;
            if (i14 < 7) {
                a aVar = aVarArr[iA];
                int i16 = i10 | 256;
                do {
                    iU += xe.b.u(aVar.f36348a[i16 >>> 8], (i16 >>> 7) & 1);
                    i16 <<= 1;
                } while (i16 < 65536);
            } else {
                a aVar2 = aVarArr[iA];
                int i17 = i10 | 256;
                do {
                    i11 <<= 1;
                    iU += xe.b.u(aVar2.f36348a[(i11 & i15) + i15 + (i17 >>> 8)], (i17 >>> 7) & 1);
                    i17 <<= 1;
                    i15 &= ~(i11 ^ i17);
                } while (i17 < 65536);
            }
            return iU2 + iU;
        }
    }

    public c(xe.b bVar, ve.e eVar, int i10, int i11, int i12, int i13) {
        super(i11);
        this.f36364s = 0;
        this.f36365t = 0;
        Class cls = Integer.TYPE;
        this.f36367w = (int[][]) Array.newInstance((Class<?>) cls, 4, 128);
        this.f36368x = new int[16];
        this.f36369y = 0;
        this.f36370z = -1;
        this.A = 0;
        this.f36358m = bVar;
        this.f36359n = eVar;
        this.f36363r = i13;
        this.f36360o = new b(i10);
        this.f36361p = new a(i11, i13);
        this.f36362q = new a(i11, i13);
        int iE = e(i12 - 1) + 1;
        this.u = iE;
        this.f36366v = (int[][]) Array.newInstance((Class<?>) cls, 4, iE);
        a();
    }

    public static int e(int i10) {
        if (i10 <= 4 && i10 >= 0) {
            return i10;
        }
        int iNumberOfLeadingZeros = Integer.numberOfLeadingZeros(i10);
        return ((31 - iNumberOfLeadingZeros) << 1) + ((i10 >>> (30 - iNumberOfLeadingZeros)) & 1);
    }

    @Override // we.a
    public void a() {
        super.a();
        int i10 = 0;
        while (true) {
            b.a[] aVarArr = this.f36360o.f36374c;
            if (i10 >= aVarArr.length) {
                this.f36361p.a();
                this.f36362q.a();
                this.f36364s = 0;
                this.f36365t = 0;
                this.A = this.f36370z + 1 + this.A;
                this.f36370z = -1;
                return;
            }
            k7.c.m(aVarArr[i10].f36348a);
            i10++;
        }
    }

    public final boolean b() {
        try {
            if ((this.f36359n.f35498g != -1) || c()) {
                while (this.A <= 2096879) {
                    xe.b bVar = this.f36358m;
                    if (bVar.f36850f + ((int) bVar.f36847c) + 4 > 65510) {
                        break;
                    }
                    if (!d()) {
                    }
                }
                return true;
            }
            return false;
        } catch (IOException unused) {
            throw new Error();
        }
    }

    public final boolean c() throws IOException {
        ve.e eVar = this.f36359n;
        if (eVar.f35498g >= eVar.f35499h) {
            return false;
        }
        k(1);
        this.f36358m.s(this.f36334d[this.f36333c.f36386a], 0, 0);
        this.f36360o.f36374c[0].a();
        this.f36370z--;
        this.A++;
        return true;
    }

    public final boolean d() throws IOException {
        char c10;
        int i10 = this.f36370z + 1;
        ve.e eVar = this.f36359n;
        if (eVar.f35498g - i10 >= eVar.f35499h) {
            return false;
        }
        int iJ = j();
        int i11 = (eVar.f35498g - this.f36370z) & this.f36331a;
        int i12 = this.f36369y;
        short[][] sArr = this.f36334d;
        int i13 = -1;
        g gVar = this.f36333c;
        xe.b bVar = this.f36358m;
        if (i12 == -1) {
            bVar.s(sArr[gVar.f36386a], i11, 0);
            b bVar2 = this.f36360o;
            c cVar = c.this;
            ve.e eVar2 = cVar.f36359n;
            bVar2.f36374c[bVar2.a(eVar2.b(cVar.f36370z + 1), eVar2.f35498g - cVar.f36370z)].a();
        } else {
            bVar.s(sArr[gVar.f36386a], i11, 1);
            int i14 = this.f36369y;
            int[] iArr = this.f36332b;
            short[] sArr2 = this.f36335e;
            if (i14 < 4) {
                bVar.s(sArr2, gVar.f36386a, 1);
                int i15 = this.f36369y;
                short[] sArr3 = this.f36336f;
                if (i15 == 0) {
                    bVar.s(sArr3, gVar.f36386a, 0);
                    bVar.s(this.f36339i[gVar.f36386a], i11, iJ != 1 ? 1 : 0);
                } else {
                    int i16 = iArr[i15];
                    bVar.s(sArr3, gVar.f36386a, 1);
                    short[] sArr4 = this.f36337g;
                    if (i15 == 1) {
                        bVar.s(sArr4, gVar.f36386a, 0);
                    } else {
                        bVar.s(sArr4, gVar.f36386a, 1);
                        bVar.s(this.f36338h, gVar.f36386a, i15 - 2);
                        if (i15 == 3) {
                            iArr[3] = iArr[2];
                        }
                        iArr[2] = iArr[1];
                    }
                    iArr[1] = iArr[0];
                    iArr[0] = i16;
                }
                if (iJ == 1) {
                    gVar.f36386a = gVar.f36386a < 7 ? 9 : 11;
                } else {
                    this.f36362q.b(iJ, i11);
                    gVar.c();
                }
            } else {
                bVar.s(sArr2, gVar.f36386a, 0);
                int i17 = this.f36369y - 4;
                gVar.d();
                this.f36361p.b(iJ, i11);
                int iE = e(i17);
                bVar.t(this.j[iJ < 6 ? iJ - 2 : 3], iE);
                if (iE >= 4) {
                    int i18 = iE >>> 1;
                    int i19 = i17 - (((iE & 1) | 2) << (i18 - 1));
                    if (iE < 14) {
                        short[] sArr5 = this.f36340k[iE - 4];
                        int length = sArr5.length | i19;
                        int i20 = 1;
                        do {
                            int i21 = length & 1;
                            length >>>= 1;
                            bVar.s(sArr5, i20, i21);
                            i20 = (i20 << 1) | i21;
                        } while (length != 1);
                        c10 = 0;
                    } else {
                        int i22 = i19 >>> 4;
                        int i23 = i18 - 5;
                        while (true) {
                            int i24 = bVar.f36846b >>> 1;
                            bVar.f36846b = i24;
                            int i25 = i23 + i13;
                            c10 = 0;
                            bVar.f36845a += (long) (i24 & (0 - ((i22 >>> i25) & 1)));
                            if (((-16777216) & i24) == 0) {
                                bVar.f36846b = i24 << 8;
                                bVar.w();
                            }
                            if (i25 == 0) {
                                break;
                            }
                            i23 = i25;
                            i13 = -1;
                        }
                        short[] sArr6 = this.f36341l;
                        int length2 = (i19 & 15) | sArr6.length;
                        int i26 = 1;
                        do {
                            int i27 = length2 & 1;
                            length2 >>>= 1;
                            bVar.s(sArr6, i26, i27);
                            i26 = (i26 << 1) | i27;
                        } while (length2 != 1);
                        this.f36365t--;
                    }
                } else {
                    c10 = 0;
                }
                iArr[3] = iArr[2];
                iArr[2] = iArr[1];
                iArr[1] = iArr[c10];
                iArr[c10] = i17;
                this.f36364s--;
            }
        }
        this.f36370z -= iJ;
        this.A += iJ;
        return true;
    }

    public final int f(int i10, g gVar, int i11) {
        return this.f36362q.f36372f[i11][i10 - 2] + g(xe.b.u(this.f36335e[gVar.f36386a], 1) + xe.b.u(this.f36334d[gVar.f36386a][i11], 1), 0, gVar, i11);
    }

    public final int g(int i10, int i11, g gVar, int i12) {
        short[] sArr = this.f36336f;
        if (i11 == 0) {
            return xe.b.u(this.f36339i[gVar.f36386a][i12], 1) + xe.b.u(sArr[gVar.f36386a], 0) + i10;
        }
        int iU = xe.b.u(sArr[gVar.f36386a], 1) + i10;
        short[] sArr2 = this.f36337g;
        if (i11 == 1) {
            return xe.b.u(sArr2[gVar.f36386a], 0) + iU;
        }
        return xe.b.u(this.f36338h[gVar.f36386a], i11 - 2) + xe.b.u(sArr2[gVar.f36386a], 1) + iU;
    }

    public final int h(int i10, int i11, int i12, int i13) {
        int i14 = i12 - 2;
        int i15 = this.f36361p.f36372f[i13][i14] + i10;
        if (i12 >= 6) {
            i14 = 3;
        }
        if (i11 < 128) {
            return i15 + this.f36367w[i14][i11];
        }
        return this.f36366v[i14][e(i11)] + this.f36368x[i11 & 15] + i15;
    }

    public final ve.f i() {
        this.f36370z++;
        return this.f36359n.d();
    }

    public abstract int j();

    public final void k(int i10) {
        this.f36370z += i10;
        this.f36359n.i(i10);
    }
}
