package v5;

import android.util.SparseArray;
import android.util.SparseBooleanArray;
import android.util.SparseIntArray;
import c5.c1;
import d7.g0;
import d7.j0;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c0 implements l5.h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f35043a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<g0> f35044b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d7.x f35045c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseIntArray f35046d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final g f35047e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final SparseArray<d0> f35048f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final SparseBooleanArray f35049g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final SparseBooleanArray f35050h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final b0 f35051i;
    public a0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public l5.j f35052k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f35053l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f35054m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f35055n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f35056o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public d0 f35057p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f35058q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f35059r;

    public class a implements x {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d7.w f35060a = new d7.w(new byte[4], 4);

        public a() {
        }

        @Override // v5.x
        public final void a(g0 g0Var, l5.j jVar, d0.c cVar) {
        }

        @Override // v5.x
        public final void c(d7.x xVar) {
            c0 c0Var = c0.this;
            SparseArray<d0> sparseArray = c0Var.f35048f;
            if (xVar.q() == 0 && (xVar.q() & 128) != 0) {
                xVar.B(6);
                int iA = xVar.a() / 4;
                for (int i10 = 0; i10 < iA; i10++) {
                    d7.w wVar = this.f35060a;
                    xVar.c(0, wVar.f21577a, 4);
                    wVar.j(0);
                    int iF = wVar.f(16);
                    wVar.l(3);
                    if (iF == 0) {
                        wVar.l(13);
                    } else {
                        int iF2 = wVar.f(13);
                        if (sparseArray.get(iF2) == null) {
                            sparseArray.put(iF2, new y(c0Var.new b(iF2)));
                            c0Var.f35053l++;
                        }
                    }
                }
                if (c0Var.f35043a != 2) {
                    sparseArray.remove(0);
                }
            }
        }
    }

    public class b implements x {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d7.w f35062a = new d7.w(new byte[5], 5);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final SparseArray<d0> f35063b = new SparseArray<>();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final SparseIntArray f35064c = new SparseIntArray();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f35065d;

        public b(int i10) {
            this.f35065d = i10;
        }

        @Override // v5.x
        public final void a(g0 g0Var, l5.j jVar, d0.c cVar) {
        }

        /* JADX WARN: Code duplicated, block: B:39:0x0128  */
        @Override // v5.x
        public final void c(d7.x xVar) {
            g0 g0Var;
            SparseArray<d0> sparseArray;
            g0 g0Var2;
            int i10;
            int i11;
            SparseArray<d0> sparseArray2;
            int i12;
            c0 c0Var = c0.this;
            SparseArray<d0> sparseArray3 = c0Var.f35048f;
            SparseBooleanArray sparseBooleanArray = c0Var.f35049g;
            g gVar = c0Var.f35047e;
            List<g0> list = c0Var.f35044b;
            int i13 = c0Var.f35043a;
            if (xVar.q() != 2) {
                return;
            }
            int i14 = 0;
            if (i13 == 1 || i13 == 2 || c0Var.f35053l == 1) {
                g0Var = list.get(0);
            } else {
                g0Var = new g0(list.get(0).c());
                list.add(g0Var);
            }
            if ((xVar.q() & 128) == 0) {
                return;
            }
            xVar.B(1);
            int iV = xVar.v();
            xVar.B(3);
            d7.w wVar = this.f35062a;
            xVar.c(0, wVar.f21577a, 2);
            wVar.j(0);
            wVar.l(3);
            c0Var.f35059r = wVar.f(13);
            xVar.c(0, wVar.f21577a, 2);
            wVar.j(0);
            wVar.l(4);
            xVar.B(wVar.f(12));
            if (i13 == 2 && c0Var.f35057p == null) {
                d0 d0VarA = gVar.a(21, new d0.b(21, null, null, j0.f21518f));
                c0Var.f35057p = d0VarA;
                d0VarA.a(g0Var, c0Var.f35052k, new d0.c(iV, 21, 8192));
            }
            SparseArray<d0> sparseArray4 = this.f35063b;
            sparseArray4.clear();
            SparseIntArray sparseIntArray = this.f35064c;
            sparseIntArray.clear();
            int iA = xVar.a();
            while (iA > 0) {
                xVar.c(i14, wVar.f21577a, 5);
                wVar.j(i14);
                int iF = wVar.f(8);
                wVar.l(3);
                int iF2 = wVar.f(13);
                wVar.l(4);
                int iF3 = wVar.f(12);
                int i15 = xVar.f21582b;
                int i16 = iA;
                int i17 = i15 + iF3;
                SparseArray<d0> sparseArray5 = sparseArray3;
                g0 g0Var3 = g0Var;
                d7.w wVar2 = wVar;
                String strTrim = null;
                ArrayList arrayList = null;
                int i18 = -1;
                while (true) {
                    if (xVar.f21582b >= i17) {
                        i11 = iV;
                        break;
                    }
                    int iQ = xVar.q();
                    i11 = iV;
                    int iQ2 = xVar.f21582b + xVar.q();
                    if (iQ2 > i17) {
                        break;
                    }
                    SparseArray<d0> sparseArray6 = sparseArray4;
                    if (iQ == 5) {
                        long jR = xVar.r();
                        if (jR == 1094921523) {
                            i18 = 129;
                        } else if (jR == 1161904947) {
                            i18 = 135;
                        } else if (jR == 1094921524) {
                            i18 = 172;
                        } else if (jR == 1212503619) {
                            i18 = 36;
                        }
                        i12 = iQ2;
                    } else if (iQ == 106) {
                        i12 = iQ2;
                        i18 = 129;
                    } else if (iQ == 122) {
                        i12 = iQ2;
                        i18 = 135;
                    } else {
                        if (iQ == 127) {
                            if (xVar.q() == 21) {
                                i18 = 172;
                            }
                        } else if (iQ == 123) {
                            i12 = iQ2;
                            i18 = 138;
                        } else if (iQ == 10) {
                            strTrim = xVar.o(3, p9.c.f30913c).trim();
                        } else if (iQ == 89) {
                            arrayList = new ArrayList();
                            while (xVar.f21582b < iQ2) {
                                String strTrim2 = xVar.o(3, p9.c.f30913c).trim();
                                xVar.q();
                                byte[] bArr = new byte[4];
                                xVar.c(0, bArr, 4);
                                arrayList.add(new d0.a(strTrim2, bArr));
                                iQ2 = iQ2;
                            }
                            i12 = iQ2;
                            i18 = 89;
                        } else {
                            i12 = iQ2;
                            if (iQ == 111) {
                                i18 = 257;
                            }
                        }
                        i12 = iQ2;
                    }
                    xVar.B(i12 - xVar.f21582b);
                    iV = i11;
                    sparseArray4 = sparseArray6;
                }
                SparseArray<d0> sparseArray7 = sparseArray4;
                xVar.A(i17);
                d0.b bVar = new d0.b(i18, strTrim, arrayList, Arrays.copyOfRange(xVar.f21581a, i15, i17));
                if (iF == 6 || iF == 5) {
                    iF = i18;
                }
                iA = i16 - (iF3 + 5);
                if (sparseBooleanArray.get(iF2)) {
                    sparseArray2 = sparseArray7;
                } else {
                    d0 d0VarA2 = (i13 == 2 && iF == 21) ? c0Var.f35057p : gVar.a(iF, bVar);
                    if (i13 != 2 || iF2 < sparseIntArray.get(iF2, 8192)) {
                        sparseIntArray.put(iF2, iF2);
                        sparseArray2 = sparseArray7;
                        sparseArray2.put(iF2, d0VarA2);
                    } else {
                        sparseArray2 = sparseArray7;
                    }
                }
                sparseArray4 = sparseArray2;
                sparseArray3 = sparseArray5;
                wVar = wVar2;
                g0Var = g0Var3;
                iV = i11;
                i14 = 0;
            }
            SparseArray<d0> sparseArray8 = sparseArray3;
            int i19 = iV;
            SparseArray<d0> sparseArray9 = sparseArray4;
            g0 g0Var4 = g0Var;
            int size = sparseIntArray.size();
            int i20 = 0;
            while (i20 < size) {
                int iKeyAt = sparseIntArray.keyAt(i20);
                int iValueAt = sparseIntArray.valueAt(i20);
                sparseBooleanArray.put(iKeyAt, true);
                c0Var.f35050h.put(iValueAt, true);
                d0 d0VarValueAt = sparseArray9.valueAt(i20);
                if (d0VarValueAt != null) {
                    if (d0VarValueAt != c0Var.f35057p) {
                        l5.j jVar = c0Var.f35052k;
                        i10 = i19;
                        d0.c cVar = new d0.c(i10, iKeyAt, 8192);
                        g0Var2 = g0Var4;
                        d0VarValueAt.a(g0Var2, jVar, cVar);
                    } else {
                        g0Var2 = g0Var4;
                        i10 = i19;
                    }
                    sparseArray = sparseArray8;
                    sparseArray.put(iValueAt, d0VarValueAt);
                } else {
                    sparseArray = sparseArray8;
                    g0Var2 = g0Var4;
                    i10 = i19;
                }
                i20++;
                g0Var4 = g0Var2;
                sparseArray8 = sparseArray;
                i19 = i10;
            }
            SparseArray<d0> sparseArray10 = sparseArray8;
            if (i13 == 2) {
                if (c0Var.f35054m) {
                    return;
                }
                c0Var.f35052k.e();
                c0Var.f35053l = 0;
                c0Var.f35054m = true;
                return;
            }
            sparseArray10.remove(this.f35065d);
            int i21 = i13 == 1 ? 0 : c0Var.f35053l - 1;
            c0Var.f35053l = i21;
            if (i21 == 0) {
                c0Var.f35052k.e();
                c0Var.f35054m = true;
            }
        }
    }

    public c0(int i10, g0 g0Var, g gVar) {
        this.f35047e = gVar;
        this.f35043a = i10;
        if (i10 == 1 || i10 == 2) {
            this.f35044b = Collections.singletonList(g0Var);
        } else {
            ArrayList arrayList = new ArrayList();
            this.f35044b = arrayList;
            arrayList.add(g0Var);
        }
        this.f35045c = new d7.x(new byte[9400], 0);
        SparseBooleanArray sparseBooleanArray = new SparseBooleanArray();
        this.f35049g = sparseBooleanArray;
        this.f35050h = new SparseBooleanArray();
        SparseArray<d0> sparseArray = new SparseArray<>();
        this.f35048f = sparseArray;
        this.f35046d = new SparseIntArray();
        this.f35051i = new b0();
        this.f35059r = -1;
        sparseBooleanArray.clear();
        sparseArray.clear();
        SparseArray sparseArray2 = new SparseArray();
        int size = sparseArray2.size();
        for (int i11 = 0; i11 < size; i11++) {
            sparseArray.put(sparseArray2.keyAt(i11), (d0) sparseArray2.valueAt(i11));
        }
        sparseArray.put(0, new y(new a()));
        this.f35057p = null;
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        a0 a0Var;
        d7.a.d(this.f35043a != 2);
        List<g0> list = this.f35044b;
        int size = list.size();
        for (int i10 = 0; i10 < size; i10++) {
            g0 g0Var = list.get(i10);
            boolean z10 = g0Var.d() == -9223372036854775807L;
            if (!z10) {
                long jC = g0Var.c();
                z10 = (jC == -9223372036854775807L || jC == 0 || jC == j10) ? false : true;
            }
            if (z10) {
                g0Var.e(j10);
            }
        }
        if (j10 != 0 && (a0Var = this.j) != null) {
            a0Var.c(j10);
        }
        this.f35045c.x(0);
        this.f35046d.clear();
        int i11 = 0;
        while (true) {
            SparseArray<d0> sparseArray = this.f35048f;
            if (i11 >= sparseArray.size()) {
                this.f35058q = 0;
                return;
            } else {
                sparseArray.valueAt(i11).b();
                i11++;
            }
        }
    }

    @Override // l5.h
    public final void e(l5.j jVar) {
        this.f35052k = jVar;
    }

    @Override // l5.h
    public final boolean f(l5.i iVar) throws IOException {
        byte[] bArr = this.f35045c.f21581a;
        l5.e eVar = (l5.e) iVar;
        eVar.b(bArr, 0, 940, false);
        for (int i10 = 0; i10 < 188; i10++) {
            int i11 = 0;
            while (true) {
                if (i11 >= 5) {
                    eVar.n(i10);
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

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v14 */
    /* JADX WARN: Type inference failed for: r1v2, types: [boolean, int] */
    @Override // l5.h
    public final int i(l5.i iVar, l5.t tVar) throws IOException {
        l5.i iVar2;
        int i10;
        ?? r10;
        int i11;
        int i12;
        boolean z10;
        int i13;
        long length = iVar.getLength();
        boolean z11 = this.f35054m;
        int i14 = this.f35043a;
        if (z11) {
            long j = -9223372036854775807L;
            b0 b0Var = this.f35051i;
            if (length != -1 && i14 != 2 && !b0Var.f35034c) {
                int i15 = this.f35059r;
                g0 g0Var = b0Var.f35032a;
                d7.x xVar = b0Var.f35033b;
                if (i15 <= 0) {
                    b0Var.a(iVar);
                    return 0;
                }
                if (!b0Var.f35036e) {
                    long length2 = iVar.getLength();
                    int iMin = (int) Math.min(112800, length2);
                    long j10 = length2 - ((long) iMin);
                    if (iVar.getPosition() != j10) {
                        tVar.f27363a = j10;
                        return 1;
                    }
                    xVar.x(iMin);
                    iVar.d();
                    iVar.f(0, xVar.f21581a, iMin);
                    int i16 = xVar.f21582b;
                    int i17 = xVar.f21583c;
                    for (int i18 = i17 - 188; i18 >= i16; i18--) {
                        byte[] bArr = xVar.f21581a;
                        int i19 = 0;
                        for (int i20 = -4; i20 <= 4; i20++) {
                            int i21 = (i20 * 188) + i18;
                            if (i21 >= i16 && i21 < i17 && bArr[i21] == 71) {
                                i19++;
                                if (i19 == 5) {
                                    long jB = nc.f.b(xVar, i18, i15);
                                    if (jB == -9223372036854775807L) {
                                        break;
                                    }
                                    j = jB;
                                    break;
                                }
                            } else {
                                i19 = 0;
                            }
                        }
                    }
                    b0Var.f35038g = j;
                    b0Var.f35036e = true;
                    return 0;
                }
                if (b0Var.f35038g == -9223372036854775807L) {
                    b0Var.a(iVar);
                    return 0;
                }
                if (b0Var.f35035d) {
                    long j11 = b0Var.f35037f;
                    if (j11 == -9223372036854775807L) {
                        b0Var.a(iVar);
                        return 0;
                    }
                    long jB2 = g0Var.b(b0Var.f35038g) - g0Var.b(j11);
                    b0Var.f35039h = jB2;
                    if (jB2 < 0) {
                        d7.p.f("TsDurationReader", "Invalid duration: " + b0Var.f35039h + ". Using TIME_UNSET instead.");
                        b0Var.f35039h = -9223372036854775807L;
                    }
                    b0Var.a(iVar);
                    return 0;
                }
                int iMin2 = (int) Math.min(112800, iVar.getLength());
                long j12 = 0;
                if (iVar.getPosition() != j12) {
                    tVar.f27363a = j12;
                    return 1;
                }
                xVar.x(iMin2);
                iVar.d();
                iVar.f(0, xVar.f21581a, iMin2);
                int i22 = xVar.f21583c;
                for (int i23 = xVar.f21582b; i23 < i22; i23++) {
                    if (xVar.f21581a[i23] == 71) {
                        long jB3 = nc.f.b(xVar, i23, i15);
                        if (jB3 != -9223372036854775807L) {
                            j = jB3;
                            break;
                        }
                    }
                }
                b0Var.f35037f = j;
                b0Var.f35035d = true;
                return 0;
            }
            if (this.f35055n) {
                i10 = i14;
                z10 = false;
                i13 = 1;
            } else {
                this.f35055n = true;
                long j13 = b0Var.f35039h;
                if (j13 != -9223372036854775807L) {
                    i13 = 1;
                    i10 = i14;
                    z10 = false;
                    a0 a0Var = new a0(new l5.a.b(), new a0.a(this.f35059r, b0Var.f35032a), j13, j13 + 1, 0L, length, 188L, 940);
                    this.j = a0Var;
                    this.f35052k.a(a0Var.f27293a);
                } else {
                    i10 = i14;
                    z10 = false;
                    i13 = 1;
                    this.f35052k.a(new l5.u.b(j13));
                }
            }
            if (this.f35056o) {
                this.f35056o = z10;
                b(0L, 0L);
                if (iVar.getPosition() != 0) {
                    tVar.f27363a = 0L;
                    return i13;
                }
            }
            a0 a0Var2 = this.j;
            if (a0Var2 != null && a0Var2.f27295c != null) {
                return a0Var2.a(iVar, tVar);
            }
            iVar2 = iVar;
            r10 = z10;
        } else {
            iVar2 = iVar;
            i10 = i14;
            r10 = 0;
        }
        d7.x xVar2 = this.f35045c;
        byte[] bArr2 = xVar2.f21581a;
        if (9400 - xVar2.f21582b < 188) {
            int iA = xVar2.a();
            if (iA > 0) {
                System.arraycopy(bArr2, xVar2.f21582b, bArr2, r10, iA);
            }
            xVar2.y(iA, bArr2);
        }
        while (xVar2.a() < 188) {
            int i24 = xVar2.f21583c;
            int i25 = iVar2.read(bArr2, i24, 9400 - i24);
            if (i25 == -1) {
                return -1;
            }
            xVar2.z(i24 + i25);
        }
        int i26 = xVar2.f21582b;
        int i27 = xVar2.f21583c;
        byte[] bArr3 = xVar2.f21581a;
        int i28 = i26;
        while (i28 < i27 && bArr3[i28] != 71) {
            i28++;
        }
        xVar2.A(i28);
        int i29 = i28 + 188;
        if (i29 > i27) {
            int i30 = (i28 - i26) + this.f35058q;
            this.f35058q = i30;
            i11 = i10;
            i12 = 2;
            if (i11 == 2 && i30 > 376) {
                throw c1.a(null, "Cannot find sync byte. Most likely not a Transport Stream.");
            }
        } else {
            i11 = i10;
            i12 = 2;
            this.f35058q = r10;
        }
        int i31 = xVar2.f21583c;
        if (i29 > i31) {
            return r10;
        }
        int iD = xVar2.d();
        if ((8388608 & iD) != 0) {
            xVar2.A(i29);
            return r10;
        }
        int i32 = (4194304 & iD) != 0 ? 1 : 0;
        int i33 = (2096896 & iD) >> 8;
        boolean z12 = (iD & 32) != 0;
        d0 d0Var = (iD & 16) != 0 ? this.f35048f.get(i33) : null;
        if (d0Var == null) {
            xVar2.A(i29);
            return r10;
        }
        if (i11 != i12) {
            int i34 = iD & 15;
            SparseIntArray sparseIntArray = this.f35046d;
            int i35 = sparseIntArray.get(i33, i34 - 1);
            sparseIntArray.put(i33, i34);
            if (i35 == i34) {
                xVar2.A(i29);
                return r10;
            }
            if (i34 != ((i35 + 1) & 15)) {
                d0Var.b();
            }
        }
        if (z12) {
            int iQ = xVar2.q();
            i32 |= (xVar2.q() & 64) != 0 ? 2 : 0;
            xVar2.B(iQ - 1);
        }
        boolean z13 = this.f35054m;
        if (i11 == i12 || z13 || !this.f35050h.get(i33, r10)) {
            xVar2.z(i29);
            d0Var.c(i32, xVar2);
            xVar2.z(i31);
        }
        if (i11 != i12 && !z13 && this.f35054m && length != -1) {
            this.f35056o = true;
        }
        xVar2.A(i29);
        return r10;
    }

    @Override // l5.h
    public final void release() {
    }
}
