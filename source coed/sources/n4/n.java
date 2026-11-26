package n4;

import android.util.Log;
import android.util.SparseArray;
import android.util.SparseBooleanArray;
import android.util.SparseIntArray;
import b5.r;
import com.google.android.gms.common.api.internal.z;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class n implements i4.e {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final long f28759m = r.g("AC-3");

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public static final long f28760n = r.g("EAC3");

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public static final long f28761o = r.g("HEVC");

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public static final /* synthetic */ int f28762p = 0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final m f28763b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f28764c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final b5.m f28765d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final b5.l f28766e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final SparseIntArray f28767f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final SparseArray<d> f28768g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SparseBooleanArray f28769h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public i4.f f28770i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int f28771k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public i f28772l;

    public class a extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b5.m f28773a = new b5.m();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final b5.l f28774b = new b5.l(new byte[4], 4);

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f28775c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f28776d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f28777e;

        public a() {
        }

        @Override // n4.n.d
        public final void a(b5.m mVar, boolean z10, i4.f fVar) {
            b5.m mVar2 = this.f28773a;
            b5.l lVar = this.f28774b;
            if (z10) {
                mVar.x(mVar.n());
                mVar.d(lVar, 3);
                lVar.l(12);
                this.f28775c = lVar.f(12);
                this.f28776d = 0;
                this.f28777e = r.e(3, lVar.f4519b, -1);
                int i10 = this.f28775c;
                mVar2.u(i10, mVar2.b() < i10 ? new byte[i10] : mVar2.f4523a);
            }
            int iMin = Math.min(mVar.a(), this.f28775c - this.f28776d);
            mVar.c(this.f28776d, mVar2.f4523a, iMin);
            int i11 = this.f28776d + iMin;
            this.f28776d = i11;
            int i12 = this.f28775c;
            if (i11 >= i12 && r.e(i12, mVar2.f4523a, this.f28777e) == 0) {
                mVar2.x(5);
                int i13 = (this.f28775c - 9) / 4;
                for (int i14 = 0; i14 < i13; i14++) {
                    mVar2.d(lVar, 4);
                    int iF = lVar.f(16);
                    lVar.l(3);
                    if (iF == 0) {
                        lVar.l(13);
                    } else {
                        int iF2 = lVar.f(13);
                        n nVar = n.this;
                        nVar.f28768g.put(iF2, nVar.new c(iF2));
                    }
                }
            }
        }

        @Override // n4.n.d
        public final void b() {
        }
    }

    public static final class b extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final e f28779a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final m f28780b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final b5.l f28781c = new b5.l(new byte[10], 10);

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f28782d = 0;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f28783e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f28784f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f28785g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f28786h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f28787i;
        public int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f28788k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public long f28789l;

        public b(e eVar, m mVar) {
            this.f28779a = eVar;
            this.f28780b = mVar;
        }

        @Override // n4.n.d
        public final void a(b5.m mVar, boolean z10, i4.f fVar) {
            e eVar;
            int i10;
            m mVar2;
            int i11 = 0;
            e eVar2 = this.f28779a;
            int i12 = -1;
            int i13 = 3;
            if (z10) {
                int i14 = this.f28782d;
                if (i14 == 2) {
                    Log.w("TsExtractor", "Unexpected start indicator reading extended header");
                } else if (i14 == 3) {
                    if (this.j != -1) {
                        Log.w("TsExtractor", "Unexpected start indicator: expected " + this.j + " more bytes");
                    }
                    eVar2.b();
                }
                this.f28782d = 1;
                this.f28783e = 0;
            }
            while (mVar.a() > 0) {
                int i15 = this.f28782d;
                if (i15 != 0) {
                    b5.l lVar = this.f28781c;
                    if (i15 == 1) {
                        eVar = eVar2;
                        if (c(mVar, lVar.f4519b, 9)) {
                            lVar.i(i11);
                            int iF = lVar.f(24);
                            if (iF != 1) {
                                Log.w("TsExtractor", "Unexpected start code prefix: " + iF);
                                this.j = -1;
                                i10 = 0;
                            } else {
                                lVar.l(8);
                                int iF2 = lVar.f(16);
                                lVar.l(5);
                                this.f28788k = lVar.e();
                                lVar.l(2);
                                this.f28784f = lVar.e();
                                this.f28785g = lVar.e();
                                lVar.l(6);
                                int iF3 = lVar.f(8);
                                this.f28787i = iF3;
                                if (iF2 == 0) {
                                    this.j = -1;
                                } else {
                                    this.j = (iF2 - 3) - iF3;
                                }
                                i10 = 2;
                            }
                            this.f28782d = i10;
                            i11 = 0;
                            this.f28783e = 0;
                        }
                    } else if (i15 != 2) {
                        if (i15 == i13) {
                            int iA = mVar.a();
                            int i16 = this.j;
                            int i17 = i16 == i12 ? 0 : iA - i16;
                            if (i17 > 0) {
                                iA -= i17;
                                mVar.v(mVar.f4524b + iA);
                            }
                            eVar2.a(mVar);
                            int i18 = this.j;
                            if (i18 != i12) {
                                int i19 = i18 - iA;
                                this.j = i19;
                                if (i19 == 0) {
                                    eVar2.b();
                                    this.f28782d = 1;
                                    this.f28783e = i11;
                                }
                            }
                        }
                        eVar = eVar2;
                    } else {
                        if (c(mVar, lVar.f4519b, Math.min(10, this.f28787i)) && c(mVar, null, this.f28787i)) {
                            lVar.i(i11);
                            this.f28789l = -1L;
                            if (this.f28784f) {
                                lVar.l(4);
                                long jF = ((long) lVar.f(i13)) << 30;
                                lVar.l(1);
                                long jF2 = ((long) (lVar.f(15) << 15)) | jF;
                                lVar.l(1);
                                long jF3 = jF2 | ((long) lVar.f(15));
                                lVar.l(1);
                                boolean z11 = this.f28786h;
                                m mVar3 = this.f28780b;
                                if (z11 || !this.f28785g) {
                                    mVar2 = mVar3;
                                } else {
                                    lVar.l(4);
                                    long jF4 = ((long) lVar.f(i13)) << 30;
                                    lVar.l(1);
                                    mVar2 = mVar3;
                                    long jF5 = jF4 | ((long) (lVar.f(15) << 15));
                                    lVar.l(1);
                                    long jF6 = jF5 | ((long) lVar.f(15));
                                    lVar.l(1);
                                    mVar2.a(jF6);
                                    this.f28786h = true;
                                }
                                this.f28789l = mVar2.a(jF3);
                            }
                            eVar = eVar2;
                            eVar.c(this.f28789l, this.f28788k);
                            this.f28782d = 3;
                            i11 = 0;
                            this.f28783e = 0;
                        } else {
                            eVar = eVar2;
                        }
                    }
                } else {
                    eVar = eVar2;
                    mVar.x(mVar.a());
                }
                eVar2 = eVar;
                i12 = -1;
                i13 = 3;
            }
        }

        @Override // n4.n.d
        public final void b() {
            this.f28782d = 0;
            this.f28783e = 0;
            this.f28786h = false;
            this.f28779a.d();
        }

        public final boolean c(b5.m mVar, byte[] bArr, int i10) {
            int iMin = Math.min(mVar.a(), i10 - this.f28783e);
            if (iMin <= 0) {
                return true;
            }
            if (bArr == null) {
                mVar.x(iMin);
            } else {
                mVar.c(this.f28783e, bArr, iMin);
            }
            int i11 = this.f28783e + iMin;
            this.f28783e = i11;
            return i11 == i10;
        }
    }

    public class c extends d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final b5.l f28790a = new b5.l(new byte[5], 5);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final b5.m f28791b = new b5.m();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f28792c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f28793d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f28794e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f28795f;

        public c(int i10) {
            this.f28792c = i10;
        }

        /* JADX WARN: Code duplicated, block: B:81:0x015b  */
        @Override // n4.n.d
        public final void a(b5.m mVar, boolean z10, i4.f fVar) {
            e fVar2;
            e cVar;
            n nVar = n.this;
            SparseBooleanArray sparseBooleanArray = nVar.f28769h;
            SparseArray<d> sparseArray = nVar.f28768g;
            int i10 = nVar.f28764c;
            int i11 = 12;
            int i12 = 3;
            b5.m mVar2 = this.f28791b;
            b5.l lVar = this.f28790a;
            if (z10) {
                mVar.x(mVar.n());
                mVar.d(lVar, 3);
                lVar.l(12);
                this.f28793d = lVar.f(12);
                this.f28794e = 0;
                this.f28795f = r.e(3, lVar.f4519b, -1);
                int i13 = this.f28793d;
                mVar2.u(i13, mVar2.b() < i13 ? new byte[i13] : mVar2.f4523a);
            }
            int iMin = Math.min(mVar.a(), this.f28793d - this.f28794e);
            mVar.c(this.f28794e, mVar2.f4523a, iMin);
            int i14 = this.f28794e + iMin;
            this.f28794e = i14;
            int i15 = this.f28793d;
            if (i14 >= i15 && r.e(i15, mVar2.f4523a, this.f28795f) == 0) {
                mVar2.x(7);
                mVar2.d(lVar, 2);
                int i16 = 4;
                lVar.l(4);
                int iF = lVar.f(12);
                mVar2.x(iF);
                if ((i10 & 16) != 0 && nVar.f28772l == null) {
                    nVar.f28772l = new i(fVar.k(21));
                }
                int i17 = ((this.f28793d - 9) - iF) - 4;
                while (i17 > 0) {
                    int i18 = 5;
                    mVar2.d(lVar, 5);
                    int iF2 = lVar.f(8);
                    lVar.l(i12);
                    int iF3 = lVar.f(13);
                    lVar.l(i16);
                    int iF4 = lVar.f(i11);
                    if (iF2 == 6) {
                        int i19 = mVar2.f4524b + iF4;
                        iF2 = -1;
                        while (mVar2.f4524b < i19) {
                            int iN = mVar2.n();
                            int iN2 = mVar2.n();
                            if (iN == i18) {
                                long jO = mVar2.o();
                                if (jO != n.f28759m) {
                                    if (jO != n.f28760n) {
                                        if (jO != n.f28761o) {
                                            break;
                                        }
                                        iF2 = 36;
                                        break;
                                    }
                                    iF2 = 135;
                                    break;
                                }
                                iF2 = 129;
                                break;
                            }
                            if (iN == 106) {
                                iF2 = 129;
                            } else if (iN == 122) {
                                iF2 = 135;
                            } else if (iN == 123) {
                                iF2 = 138;
                            }
                            mVar2.x(iN2);
                            i18 = 5;
                        }
                        mVar2.w(i19);
                    } else {
                        mVar2.x(iF4);
                    }
                    i17 -= iF4 + 5;
                    int i20 = (i10 & 16) != 0 ? iF2 : iF3;
                    if (!sparseBooleanArray.get(i20)) {
                        if (iF2 == 2) {
                            fVar2 = new f(fVar.k(i20));
                        } else if (iF2 == 3 || iF2 == 4) {
                            fVar2 = new j(fVar.k(i20));
                        } else {
                            e eVar = null;
                            if (iF2 == 15) {
                                if ((i10 & 2) == 0) {
                                    cVar = new n4.c(fVar.k(i20), new i4.d());
                                    eVar = cVar;
                                }
                                fVar2 = eVar;
                            } else if (iF2 != 21) {
                                if (iF2 != 27) {
                                    if (iF2 == 36) {
                                        i4.m mVarK = fVar.k(i20);
                                        int i21 = nVar.f28771k;
                                        nVar.f28771k = i21 + 1;
                                        fVar2 = new h(mVarK, new z(fVar.k(i21)));
                                    } else if (iF2 == 135) {
                                        fVar2 = new n4.a(fVar.k(i20), true);
                                    } else if (iF2 == 138) {
                                        fVar2 = new n4.d(fVar.k(i20));
                                    } else if (iF2 == 129) {
                                        fVar2 = new n4.a(fVar.k(i20), false);
                                    } else if (iF2 == 130) {
                                        fVar2 = new n4.d(fVar.k(i20));
                                    }
                                } else if ((i10 & 4) == 0) {
                                    i4.m mVarK2 = fVar.k(i20);
                                    int i22 = nVar.f28771k;
                                    nVar.f28771k = i22 + 1;
                                    cVar = new g(mVarK2, new z(fVar.k(i22)), (i10 & 1) != 0, (i10 & 8) != 0);
                                    eVar = cVar;
                                }
                                fVar2 = eVar;
                            } else if ((i10 & 16) != 0) {
                                fVar2 = nVar.f28772l;
                            } else {
                                int i23 = nVar.f28771k;
                                nVar.f28771k = i23 + 1;
                                fVar2 = new i(fVar.k(i23));
                            }
                        }
                        if (fVar2 != null) {
                            sparseBooleanArray.put(i20, true);
                            sparseArray.put(iF3, new b(fVar2, nVar.f28763b));
                        }
                    }
                    i11 = 12;
                    i12 = 3;
                    i16 = 4;
                }
                if ((i10 & 16) == 0) {
                    sparseArray.remove(0);
                    sparseArray.remove(this.f28792c);
                    fVar.e();
                } else if (!nVar.j) {
                    fVar.e();
                }
                nVar.j = true;
            }
        }

        @Override // n4.n.d
        public final void b() {
        }
    }

    public static abstract class d {
        public abstract void a(b5.m mVar, boolean z10, i4.f fVar);

        public abstract void b();
    }

    public n() {
        this(new m(0L), 0);
    }

    public n(m mVar, int i10) {
        this.f28763b = mVar;
        this.f28764c = i10;
        this.f28765d = new b5.m(940);
        this.f28766e = new b5.l(new byte[3], 3);
        SparseArray<d> sparseArray = new SparseArray<>();
        this.f28768g = sparseArray;
        SparseBooleanArray sparseBooleanArray = new SparseBooleanArray();
        this.f28769h = sparseBooleanArray;
        this.f28767f = new SparseIntArray();
        sparseBooleanArray.clear();
        sparseArray.clear();
        sparseArray.put(0, new a());
        this.f28772l = null;
        this.f28771k = 8192;
    }

    @Override // i4.e
    public final void b() {
        this.f28763b.f28758c = Long.MIN_VALUE;
        this.f28765d.t();
        this.f28767f.clear();
        this.f28769h.clear();
        SparseArray<d> sparseArray = this.f28768g;
        sparseArray.clear();
        sparseArray.put(0, new a());
        this.f28772l = null;
        this.f28771k = 8192;
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        byte[] bArr = this.f28765d.f4523a;
        bVar.b(bArr, 0, 940, false);
        for (int i10 = 0; i10 < 188; i10++) {
            int i11 = 0;
            while (true) {
                if (i11 == 5) {
                    bVar.f(i10);
                    return true;
                }
                if (bArr[(i11 * 188) + i10] != 71) {
                    break;
                }
                i11++;
            }
        }
        return false;
    }

    @Override // i4.e
    public final void f(i4.f fVar) {
        this.f28770i = fVar;
        fVar.d(i4.l.f24286a);
    }

    @Override // i4.e
    public final int g(i4.b bVar, i4.j jVar) throws InterruptedException, IOException {
        boolean z10;
        d dVar;
        b5.m mVar = this.f28765d;
        byte[] bArr = mVar.f4523a;
        if (940 - mVar.f4524b < 188) {
            int iA = mVar.a();
            if (iA > 0) {
                System.arraycopy(bArr, mVar.f4524b, bArr, 0, iA);
            }
            mVar.u(iA, bArr);
        }
        while (mVar.a() < 188) {
            int i10 = mVar.f4525c;
            int iC = bVar.c(bArr, i10, 940 - i10);
            if (iC == -1) {
                return -1;
            }
            mVar.v(i10 + iC);
        }
        int i11 = mVar.f4525c;
        int i12 = mVar.f4524b;
        while (i12 < i11 && bArr[i12] != 71) {
            i12++;
        }
        mVar.w(i12);
        int i13 = i12 + 188;
        if (i13 > i11) {
            return 0;
        }
        mVar.x(1);
        b5.l lVar = this.f28766e;
        mVar.d(lVar, 3);
        if (lVar.e()) {
            mVar.w(i13);
            return 0;
        }
        boolean zE = lVar.e();
        lVar.l(1);
        int iF = lVar.f(13);
        lVar.l(2);
        boolean zE2 = lVar.e();
        boolean zE3 = lVar.e();
        int iF2 = lVar.f(4);
        if ((this.f28764c & 16) == 0) {
            SparseIntArray sparseIntArray = this.f28767f;
            int i14 = sparseIntArray.get(iF, iF2 - 1);
            sparseIntArray.put(iF, iF2);
            if (i14 != iF2) {
                z10 = iF2 != (i14 + 1) % 16;
            } else if (zE3) {
                mVar.w(i13);
                return 0;
            }
        }
        if (zE2) {
            mVar.x(mVar.n());
        }
        if (zE3 && (dVar = this.f28768g.get(iF)) != null) {
            if (z10) {
                dVar.b();
            }
            mVar.v(i13);
            dVar.a(mVar, zE, this.f28770i);
            a1.h.f(mVar.f4524b <= i13);
            mVar.v(i11);
        }
        mVar.w(i13);
        return 0;
    }
}
