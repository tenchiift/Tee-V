package a0;

import android.view.View;
import androidx.appcompat.app.q;
import com.huawei.hms.ads.jsb.constant.Constant;
import com.huawei.hms.framework.common.NetworkUtil;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;

/* JADX INFO: loaded from: classes.dex */
public class h {
    public int A;
    public float B;
    public final int[] C;
    public float D;
    public boolean E;
    public boolean F;
    public boolean G;
    public int H;
    public int I;
    public final e J;
    public final e K;
    public final e L;
    public final e M;
    public final e N;
    public final e O;
    public final e P;
    public final e Q;
    public final e[] R;
    public final ArrayList<e> S;
    public final boolean[] T;
    public final a[] U;
    public h V;
    public int W;
    public int X;
    public float Y;
    public int Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public int f48a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public b0.c f49b;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public int f50b0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public b0.c f51c;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public int f52c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public int f54d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public int f56e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public float f58f0;

    /* JADX INFO: renamed from: g0, reason: collision with root package name */
    public float f60g0;

    /* JADX INFO: renamed from: h0, reason: collision with root package name */
    public View f62h0;

    /* JADX INFO: renamed from: i0, reason: collision with root package name */
    public int f64i0;
    public String j;

    /* JADX INFO: renamed from: j0, reason: collision with root package name */
    public String f65j0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f66k;

    /* JADX INFO: renamed from: k0, reason: collision with root package name */
    public int f67k0;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f68l;

    /* JADX INFO: renamed from: l0, reason: collision with root package name */
    public int f69l0;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f70m;

    /* JADX INFO: renamed from: m0, reason: collision with root package name */
    public final float[] f71m0;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f72n;

    /* JADX INFO: renamed from: n0, reason: collision with root package name */
    public final h[] f73n0;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f74o;
    public final h[] o0;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f75p;

    /* JADX INFO: renamed from: p0, reason: collision with root package name */
    public int f76p0;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f77q;

    /* JADX INFO: renamed from: q0, reason: collision with root package name */
    public int f78q0;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f79r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f80s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final int[] f81t;
    public int u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f82v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public float f83w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f84x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f85y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public float f86z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f47a = false;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public b0.l f53d = null;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public b0.n f55e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean[] f57f = {true, true};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f59g = true;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f61h = -1;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f63i = -1;

    /* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
    /* JADX WARN: Unknown enum class pattern. Please report as an issue! */
    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f87a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public static final a f88b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final a f89c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final a f90d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final /* synthetic */ a[] f91e;

        static {
            a aVar = new a("FIXED", 0);
            f87a = aVar;
            a aVar2 = new a("WRAP_CONTENT", 1);
            f88b = aVar2;
            a aVar3 = new a("MATCH_CONSTRAINT", 2);
            f89c = aVar3;
            a aVar4 = new a("MATCH_PARENT", 3);
            f90d = aVar4;
            f91e = new a[]{aVar, aVar2, aVar3, aVar4};
        }

        public a() {
            throw null;
        }

        public static a valueOf(String str) {
            return (a) Enum.valueOf(a.class, str);
        }

        public static a[] values() {
            return (a[]) f91e.clone();
        }
    }

    public h() {
        new HashMap();
        this.f66k = false;
        this.f68l = false;
        this.f70m = false;
        this.f72n = false;
        this.f74o = -1;
        this.f75p = -1;
        this.f77q = 0;
        this.f79r = 0;
        this.f80s = 0;
        this.f81t = new int[2];
        this.u = 0;
        this.f82v = 0;
        this.f83w = 1.0f;
        this.f84x = 0;
        this.f85y = 0;
        this.f86z = 1.0f;
        this.A = -1;
        this.B = 1.0f;
        this.C = new int[]{NetworkUtil.UNAVAILABLE, NetworkUtil.UNAVAILABLE};
        this.D = Float.NaN;
        this.E = false;
        this.G = false;
        this.H = 0;
        this.I = 0;
        e eVar = new e(this, e.a.f36a);
        this.J = eVar;
        e eVar2 = new e(this, e.a.f37b);
        this.K = eVar2;
        e eVar3 = new e(this, e.a.f38c);
        this.L = eVar3;
        e eVar4 = new e(this, e.a.f39d);
        this.M = eVar4;
        e eVar5 = new e(this, e.a.f40e);
        this.N = eVar5;
        e eVar6 = new e(this, e.a.f42g);
        this.O = eVar6;
        e eVar7 = new e(this, e.a.f43h);
        this.P = eVar7;
        e eVar8 = new e(this, e.a.f41f);
        this.Q = eVar8;
        this.R = new e[]{eVar, eVar3, eVar2, eVar4, eVar5, eVar8};
        ArrayList<e> arrayList = new ArrayList<>();
        this.S = arrayList;
        this.T = new boolean[2];
        a aVar = a.f87a;
        this.U = new a[]{aVar, aVar};
        this.V = null;
        this.W = 0;
        this.X = 0;
        this.Y = 0.0f;
        this.Z = -1;
        this.f48a0 = 0;
        this.f50b0 = 0;
        this.f52c0 = 0;
        this.f58f0 = 0.5f;
        this.f60g0 = 0.5f;
        this.f64i0 = 0;
        this.f65j0 = null;
        this.f67k0 = 0;
        this.f69l0 = 0;
        this.f71m0 = new float[]{-1.0f, -1.0f};
        this.f73n0 = new h[]{null, null};
        this.o0 = new h[]{null, null};
        this.f76p0 = -1;
        this.f78q0 = -1;
        arrayList.add(eVar);
        arrayList.add(eVar2);
        arrayList.add(eVar3);
        arrayList.add(eVar4);
        arrayList.add(eVar6);
        arrayList.add(eVar7);
        arrayList.add(eVar8);
        arrayList.add(eVar5);
    }

    public static void G(int i10, int i11, String str, StringBuilder sb2) {
        if (i10 == i11) {
            return;
        }
        sb2.append(str);
        sb2.append(" :   ");
        sb2.append(i10);
        sb2.append(",\n");
    }

    public static void H(StringBuilder sb2, String str, float f10, float f11) {
        if (f10 == f11) {
            return;
        }
        sb2.append(str);
        sb2.append(" :   ");
        sb2.append(f10);
        sb2.append(",\n");
    }

    public static void o(StringBuilder sb2, String str, int i10, int i11, int i12, int i13, int i14, float f10, a aVar) {
        sb2.append(str);
        sb2.append(" :  {\n");
        String string = aVar.toString();
        if (!"FIXED".equals(string)) {
            f.d(sb2, "      behavior", " :   ", string, ",\n");
        }
        G(i10, 0, "      size", sb2);
        G(i11, 0, "      min", sb2);
        G(i12, NetworkUtil.UNAVAILABLE, "      max", sb2);
        G(i13, 0, "      matchMin", sb2);
        G(i14, 0, "      matchDef", sb2);
        H(sb2, "      matchPercent", f10, 1.0f);
        sb2.append("    },\n");
    }

    public static void p(StringBuilder sb2, String str, e eVar) {
        if (eVar.f32f == null) {
            return;
        }
        sb2.append("    ");
        sb2.append(str);
        sb2.append(" : [ '");
        sb2.append(eVar.f32f);
        sb2.append("'");
        if (eVar.f34h != Integer.MIN_VALUE || eVar.f33g != 0) {
            sb2.append(",");
            sb2.append(eVar.f33g);
            if (eVar.f34h != Integer.MIN_VALUE) {
                sb2.append(",");
                sb2.append(eVar.f34h);
                sb2.append(",");
            }
        }
        sb2.append(" ] ,\n");
    }

    public boolean A() {
        if (this.f66k) {
            return true;
        }
        return this.J.f29c && this.L.f29c;
    }

    public boolean B() {
        if (this.f68l) {
            return true;
        }
        return this.K.f29c && this.M.f29c;
    }

    public void C() {
        this.J.j();
        this.K.j();
        this.L.j();
        this.M.j();
        this.N.j();
        this.O.j();
        this.P.j();
        this.Q.j();
        this.V = null;
        this.D = Float.NaN;
        this.W = 0;
        this.X = 0;
        this.Y = 0.0f;
        this.Z = -1;
        this.f48a0 = 0;
        this.f50b0 = 0;
        this.f52c0 = 0;
        this.f54d0 = 0;
        this.f56e0 = 0;
        this.f58f0 = 0.5f;
        this.f60g0 = 0.5f;
        a[] aVarArr = this.U;
        a aVar = a.f87a;
        aVarArr[0] = aVar;
        aVarArr[1] = aVar;
        this.f62h0 = null;
        this.f64i0 = 0;
        this.f67k0 = 0;
        this.f69l0 = 0;
        float[] fArr = this.f71m0;
        fArr[0] = -1.0f;
        fArr[1] = -1.0f;
        this.f74o = -1;
        this.f75p = -1;
        int[] iArr = this.C;
        iArr[0] = Integer.MAX_VALUE;
        iArr[1] = Integer.MAX_VALUE;
        this.f79r = 0;
        this.f80s = 0;
        this.f83w = 1.0f;
        this.f86z = 1.0f;
        this.f82v = NetworkUtil.UNAVAILABLE;
        this.f85y = NetworkUtil.UNAVAILABLE;
        this.u = 0;
        this.f84x = 0;
        this.A = -1;
        this.B = 1.0f;
        boolean[] zArr = this.f57f;
        zArr[0] = true;
        zArr[1] = true;
        this.G = false;
        boolean[] zArr2 = this.T;
        zArr2[0] = false;
        zArr2[1] = false;
        this.f59g = true;
        int[] iArr2 = this.f81t;
        iArr2[0] = 0;
        iArr2[1] = 0;
        this.f61h = -1;
        this.f63i = -1;
    }

    public final void D() {
        h hVar = this.V;
        if (hVar != null && (hVar instanceof i)) {
            ((i) hVar).getClass();
        }
        ArrayList<e> arrayList = this.S;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            arrayList.get(i10).j();
        }
    }

    public final void E() {
        this.f66k = false;
        this.f68l = false;
        this.f70m = false;
        this.f72n = false;
        ArrayList<e> arrayList = this.S;
        int size = arrayList.size();
        for (int i10 = 0; i10 < size; i10++) {
            e eVar = arrayList.get(i10);
            eVar.f29c = false;
            eVar.f28b = 0;
        }
    }

    public void F(y.c cVar) {
        this.J.k();
        this.K.k();
        this.L.k();
        this.M.k();
        this.N.k();
        this.Q.k();
        this.O.k();
        this.P.k();
    }

    public final void I(int i10) {
        this.f52c0 = i10;
        this.E = i10 > 0;
    }

    public final void J(int i10, int i11) {
        if (this.f66k) {
            return;
        }
        this.J.l(i10);
        this.L.l(i11);
        this.f48a0 = i10;
        this.W = i11 - i10;
        this.f66k = true;
    }

    public final void K(int i10, int i11) {
        if (this.f68l) {
            return;
        }
        this.K.l(i10);
        this.M.l(i11);
        this.f50b0 = i10;
        this.X = i11 - i10;
        if (this.E) {
            this.N.l(i10 + this.f52c0);
        }
        this.f68l = true;
    }

    public final void L(int i10) {
        this.X = i10;
        int i11 = this.f56e0;
        if (i10 < i11) {
            this.X = i11;
        }
    }

    public final void M(a aVar) {
        this.U[0] = aVar;
    }

    public final void N(a aVar) {
        this.U[1] = aVar;
    }

    public final void O(int i10) {
        this.W = i10;
        int i11 = this.f54d0;
        if (i10 < i11) {
            this.W = i11;
        }
    }

    public void P(boolean z10, boolean z11) {
        int i10;
        int i11;
        b0.l lVar = this.f53d;
        boolean z12 = z10 & lVar.f4396g;
        b0.n nVar = this.f55e;
        boolean z13 = z11 & nVar.f4396g;
        int i12 = lVar.f4397h.f4363g;
        int i13 = nVar.f4397h.f4363g;
        int i14 = lVar.f4398i.f4363g;
        int i15 = nVar.f4398i.f4363g;
        int i16 = i15 - i13;
        if (i14 - i12 < 0 || i16 < 0 || i12 == Integer.MIN_VALUE || i12 == Integer.MAX_VALUE || i13 == Integer.MIN_VALUE || i13 == Integer.MAX_VALUE || i14 == Integer.MIN_VALUE || i14 == Integer.MAX_VALUE || i15 == Integer.MIN_VALUE || i15 == Integer.MAX_VALUE) {
            i14 = 0;
            i15 = 0;
            i12 = 0;
            i13 = 0;
        }
        int i17 = i14 - i12;
        int i18 = i15 - i13;
        if (z12) {
            this.f48a0 = i12;
        }
        if (z13) {
            this.f50b0 = i13;
        }
        if (this.f64i0 == 8) {
            this.W = 0;
            this.X = 0;
            return;
        }
        a aVar = a.f87a;
        a[] aVarArr = this.U;
        if (z12) {
            if (aVarArr[0] == aVar && i17 < (i11 = this.W)) {
                i17 = i11;
            }
            this.W = i17;
            int i19 = this.f54d0;
            if (i17 < i19) {
                this.W = i19;
            }
        }
        if (z13) {
            if (aVarArr[1] == aVar && i18 < (i10 = this.X)) {
                i18 = i10;
            }
            this.X = i18;
            int i20 = this.f56e0;
            if (i18 < i20) {
                this.X = i20;
            }
        }
    }

    public void Q(y.d dVar, boolean z10) {
        int i10;
        int i11;
        b0.n nVar;
        b0.l lVar;
        dVar.getClass();
        int iN = y.d.n(this.J);
        int iN2 = y.d.n(this.K);
        int iN3 = y.d.n(this.L);
        int iN4 = y.d.n(this.M);
        if (z10 && (lVar = this.f53d) != null) {
            b0.f fVar = lVar.f4397h;
            if (fVar.j) {
                b0.f fVar2 = lVar.f4398i;
                if (fVar2.j) {
                    iN = fVar.f4363g;
                    iN3 = fVar2.f4363g;
                }
            }
        }
        if (z10 && (nVar = this.f55e) != null) {
            b0.f fVar3 = nVar.f4397h;
            if (fVar3.j) {
                b0.f fVar4 = nVar.f4398i;
                if (fVar4.j) {
                    iN2 = fVar3.f4363g;
                    iN4 = fVar4.f4363g;
                }
            }
        }
        int i12 = iN4 - iN2;
        if (iN3 - iN < 0 || i12 < 0 || iN == Integer.MIN_VALUE || iN == Integer.MAX_VALUE || iN2 == Integer.MIN_VALUE || iN2 == Integer.MAX_VALUE || iN3 == Integer.MIN_VALUE || iN3 == Integer.MAX_VALUE || iN4 == Integer.MIN_VALUE || iN4 == Integer.MAX_VALUE) {
            iN = 0;
            iN2 = 0;
            iN3 = 0;
            iN4 = 0;
        }
        int i13 = iN3 - iN;
        int i14 = iN4 - iN2;
        this.f48a0 = iN;
        this.f50b0 = iN2;
        if (this.f64i0 == 8) {
            this.W = 0;
            this.X = 0;
            return;
        }
        a[] aVarArr = this.U;
        a aVar = aVarArr[0];
        a aVar2 = a.f87a;
        if (aVar == aVar2 && i13 < (i11 = this.W)) {
            i13 = i11;
        }
        if (aVarArr[1] == aVar2 && i14 < (i10 = this.X)) {
            i14 = i10;
        }
        this.W = i13;
        this.X = i14;
        int i15 = this.f56e0;
        if (i14 < i15) {
            this.X = i15;
        }
        int i16 = this.f54d0;
        if (i13 < i16) {
            this.W = i16;
        }
        int i17 = this.f82v;
        a aVar3 = a.f89c;
        if (i17 > 0 && aVar == aVar3) {
            this.W = Math.min(this.W, i17);
        }
        int i18 = this.f85y;
        if (i18 > 0 && aVarArr[1] == aVar3) {
            this.X = Math.min(this.X, i18);
        }
        int i19 = this.W;
        if (i13 != i19) {
            this.f61h = i19;
        }
        int i20 = this.X;
        if (i14 != i20) {
            this.f63i = i20;
        }
    }

    public final void a(i iVar, y.d dVar, HashSet<h> hashSet, int i10, boolean z10) {
        if (z10) {
            if (!hashSet.contains(this)) {
                return;
            }
            m.a(iVar, dVar, this);
            hashSet.remove(this);
            b(dVar, iVar.W(64));
        }
        if (i10 == 0) {
            HashSet<e> hashSet2 = this.J.f27a;
            if (hashSet2 != null) {
                Iterator<e> it = hashSet2.iterator();
                while (it.hasNext()) {
                    it.next().f30d.a(iVar, dVar, hashSet, i10, true);
                }
            }
            HashSet<e> hashSet3 = this.L.f27a;
            if (hashSet3 != null) {
                Iterator<e> it2 = hashSet3.iterator();
                while (it2.hasNext()) {
                    it2.next().f30d.a(iVar, dVar, hashSet, i10, true);
                }
                return;
            }
            return;
        }
        HashSet<e> hashSet4 = this.K.f27a;
        if (hashSet4 != null) {
            Iterator<e> it3 = hashSet4.iterator();
            while (it3.hasNext()) {
                it3.next().f30d.a(iVar, dVar, hashSet, i10, true);
            }
        }
        HashSet<e> hashSet5 = this.M.f27a;
        if (hashSet5 != null) {
            Iterator<e> it4 = hashSet5.iterator();
            while (it4.hasNext()) {
                it4.next().f30d.a(iVar, dVar, hashSet, i10, true);
            }
        }
        HashSet<e> hashSet6 = this.N.f27a;
        if (hashSet6 != null) {
            Iterator<e> it5 = hashSet6.iterator();
            while (it5.hasNext()) {
                it5.next().f30d.a(iVar, dVar, hashSet, i10, true);
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:123:0x0207  */
    /* JADX WARN: Code duplicated, block: B:127:0x020f  */
    /* JADX WARN: Code duplicated, block: B:130:0x0218  */
    /* JADX WARN: Code duplicated, block: B:132:0x021e  */
    /* JADX WARN: Code duplicated, block: B:134:0x0228  */
    /* JADX WARN: Code duplicated, block: B:137:0x0233  */
    /* JADX WARN: Code duplicated, block: B:138:0x023c  */
    /* JADX WARN: Code duplicated, block: B:148:0x0262  */
    /* JADX WARN: Code duplicated, block: B:160:0x0288  */
    /* JADX WARN: Code duplicated, block: B:164:0x0293  */
    /* JADX WARN: Code duplicated, block: B:167:0x029c  */
    /* JADX WARN: Code duplicated, block: B:168:0x029f  */
    /* JADX WARN: Code duplicated, block: B:171:0x02af  */
    /* JADX WARN: Code duplicated, block: B:173:0x02b6  */
    /* JADX WARN: Code duplicated, block: B:176:0x02bd  */
    /* JADX WARN: Code duplicated, block: B:178:0x02c2  */
    /* JADX WARN: Code duplicated, block: B:181:0x02e1  */
    /* JADX WARN: Code duplicated, block: B:183:0x02e9  */
    /* JADX WARN: Code duplicated, block: B:186:0x02ef  */
    /* JADX WARN: Code duplicated, block: B:190:0x02f7  */
    /* JADX WARN: Code duplicated, block: B:253:0x03a9  */
    /* JADX WARN: Code duplicated, block: B:255:0x03ad  */
    /* JADX WARN: Code duplicated, block: B:263:0x03c7  */
    /* JADX WARN: Code duplicated, block: B:267:0x03d0  */
    /* JADX WARN: Code duplicated, block: B:26:0x0067  */
    /* JADX WARN: Code duplicated, block: B:270:0x03de  */
    /* JADX WARN: Code duplicated, block: B:274:0x03eb  */
    /* JADX WARN: Code duplicated, block: B:278:0x0401  */
    /* JADX WARN: Code duplicated, block: B:280:0x0406 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:283:0x040c  */
    /* JADX WARN: Code duplicated, block: B:286:0x0412  */
    /* JADX WARN: Code duplicated, block: B:28:0x0072  */
    /* JADX WARN: Code duplicated, block: B:291:0x041e  */
    /* JADX WARN: Code duplicated, block: B:294:0x0425  */
    /* JADX WARN: Code duplicated, block: B:297:0x042b  */
    /* JADX WARN: Code duplicated, block: B:299:0x042e  */
    /* JADX WARN: Code duplicated, block: B:302:0x0449  */
    /* JADX WARN: Code duplicated, block: B:337:0x0542  */
    /* JADX WARN: Code duplicated, block: B:339:0x0558  */
    /* JADX WARN: Code duplicated, block: B:355:0x05a9  */
    /* JADX WARN: Code duplicated, block: B:358:0x05b9  */
    /* JADX WARN: Code duplicated, block: B:359:0x05bb  */
    /* JADX WARN: Code duplicated, block: B:361:0x05be  */
    /* JADX WARN: Code duplicated, block: B:398:0x067a  */
    /* JADX WARN: Code duplicated, block: B:400:0x0680  */
    /* JADX WARN: Code duplicated, block: B:402:0x0687  */
    /* JADX WARN: Code duplicated, block: B:403:0x06b0  */
    /* JADX WARN: Code duplicated, block: B:406:0x06de  */
    /* JADX WARN: Code duplicated, block: B:40:0x0096  */
    /* JADX WARN: Code duplicated, block: B:410:0x008d A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:45:0x00a0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:46:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:48:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:52:0x00bb  */
    /* JADX WARN: Code duplicated, block: B:56:0x00d3  */
    /* JADX WARN: Code duplicated, block: B:59:0x00de  */
    /* JADX WARN: Code duplicated, block: B:63:0x00f6  */
    /* JADX WARN: Code duplicated, block: B:66:0x0101  */
    /* JADX WARN: Code duplicated, block: B:69:0x0113  */
    /* JADX WARN: Code duplicated, block: B:73:0x0123  */
    /* JADX WARN: Code duplicated, block: B:77:0x012d  */
    /* JADX WARN: Code duplicated, block: B:81:0x0145  */
    /* JADX WARN: Code duplicated, block: B:84:0x0150  */
    /* JADX WARN: Code duplicated, block: B:88:0x0168  */
    /* JADX WARN: Code duplicated, block: B:91:0x0173  */
    public void b(y.d dVar, boolean z10) {
        char c10;
        char c11;
        boolean z11;
        boolean z12;
        int i10;
        boolean z13;
        boolean[] zArr;
        boolean z14;
        boolean z15;
        HashSet<e> hashSet;
        h hVar;
        i iVar;
        WeakReference<e> weakReference;
        WeakReference<e> weakReference2;
        h hVar2;
        i iVar2;
        WeakReference<e> weakReference3;
        WeakReference<e> weakReference4;
        boolean[] zArr2;
        e eVar;
        boolean[] zArr3;
        boolean z16;
        boolean z17;
        int i11;
        int i12;
        int i13;
        boolean z18;
        int i14;
        int i15;
        a[] aVarArr;
        a aVar;
        a aVar2;
        boolean z19;
        a aVar3;
        boolean z20;
        int i16;
        float f10;
        int i17;
        int i18;
        y.f fVar;
        y.f fVar2;
        int i19;
        int i20;
        boolean z21;
        int i21;
        boolean z22;
        boolean z23;
        e eVar2;
        int i22;
        boolean z24;
        boolean z25;
        y.f fVar3;
        y.f fVar4;
        y.f fVar5;
        int i23;
        int i24;
        char c12;
        boolean z26;
        boolean z27;
        b0.n nVar;
        boolean z28;
        b0.l lVar;
        int i25;
        int i26;
        boolean zX;
        boolean zY;
        b0.l lVar2;
        b0.n nVar2;
        boolean z29;
        ArrayList<e> arrayList;
        int size;
        int i27;
        HashSet<e> hashSet2;
        y.d dVar2 = dVar;
        e eVar3 = this.J;
        y.f fVarK = dVar2.k(eVar3);
        e eVar4 = this.L;
        y.f fVarK2 = dVar2.k(eVar4);
        e eVar5 = this.K;
        y.f fVarK3 = dVar2.k(eVar5);
        e eVar6 = this.M;
        y.f fVarK4 = dVar2.k(eVar6);
        e eVar7 = this.N;
        y.f fVarK5 = dVar2.k(eVar7);
        h hVar3 = this.V;
        a aVar4 = a.f88b;
        if (hVar3 != null) {
            a[] aVarArr2 = hVar3.U;
            c10 = 0;
            z12 = aVarArr2[0] == aVar4;
            boolean z30 = aVarArr2[1] == aVar4;
            int i28 = this.f77q;
            if (i28 != 1) {
                c11 = 1;
                if (i28 == 2) {
                    z11 = z30;
                    z12 = false;
                } else if (i28 != 3) {
                    z11 = z30;
                }
            } else {
                c11 = 1;
                z11 = false;
            }
            i10 = this.f64i0;
            z13 = z11;
            zArr = this.T;
            if (i10 == 8) {
                arrayList = this.S;
                size = arrayList.size();
                z14 = z12;
                i27 = 0;
                while (true) {
                    if (i27 < size) {
                        if (!zArr[c10] || zArr[c11]) {
                            break;
                            break;
                        }
                        return;
                    }
                    int i29 = size;
                    hashSet2 = arrayList.get(i27).f27a;
                    if (hashSet2 != null && hashSet2.size() > 0) {
                        break;
                    }
                    i27++;
                    size = i29;
                }
            } else {
                z14 = z12;
            }
            z15 = this.f66k;
            if (z15 || this.f68l) {
                if (z15) {
                    dVar2.d(fVarK, this.f48a0);
                    dVar2.d(fVarK2, this.f48a0 + this.W);
                    if (z14 && (hVar2 = this.V) != null) {
                        iVar2 = (i) hVar2;
                        weakReference3 = iVar2.I0;
                        if (weakReference3 != null || weakReference3.get() == null || eVar3.d() > iVar2.I0.get().d()) {
                            iVar2.I0 = new WeakReference<>(eVar3);
                        }
                        weakReference4 = iVar2.K0;
                        if (weakReference4 != null || weakReference4.get() == null || eVar4.d() > iVar2.K0.get().d()) {
                            iVar2.K0 = new WeakReference<>(eVar4);
                        }
                    }
                }
                if (this.f68l) {
                    dVar2.d(fVarK3, this.f50b0);
                    dVar2.d(fVarK4, this.f50b0 + this.X);
                    hashSet = eVar7.f27a;
                    if (hashSet != null && hashSet.size() > 0) {
                        dVar2.d(fVarK5, this.f50b0 + this.f52c0);
                    }
                    if (z13 && (hVar = this.V) != null) {
                        iVar = (i) hVar;
                        weakReference = iVar.H0;
                        if (weakReference != null || weakReference.get() == null || eVar5.d() > iVar.H0.get().d()) {
                            iVar.H0 = new WeakReference<>(eVar5);
                        }
                        weakReference2 = iVar.J0;
                        if (weakReference2 != null || weakReference2.get() == null || eVar6.d() > iVar.J0.get().d()) {
                            iVar.J0 = new WeakReference<>(eVar6);
                        }
                    }
                }
                if (this.f66k && this.f68l) {
                    this.f66k = false;
                    this.f68l = false;
                    return;
                }
            }
            zArr2 = this.f57f;
            if (z10 || (lVar2 = this.f53d) == null || (nVar2 = this.f55e) == null) {
                eVar = eVar7;
                zArr3 = zArr2;
            } else {
                eVar = eVar7;
                b0.f fVar6 = lVar2.f4397h;
                zArr3 = zArr2;
                if (fVar6.j && lVar2.f4398i.j && nVar2.f4397h.j && nVar2.f4398i.j) {
                    dVar2.d(fVarK, fVar6.f4363g);
                    dVar2.d(fVarK2, this.f53d.f4398i.f4363g);
                    dVar2.d(fVarK3, this.f55e.f4397h.f4363g);
                    dVar2.d(fVarK4, this.f55e.f4398i.f4363g);
                    dVar2.d(fVarK5, this.f55e.f4382k.f4363g);
                    if (this.V == null) {
                        z29 = false;
                    } else {
                        if (z14 && zArr3[0] && !x()) {
                            dVar2.f(dVar2.k(this.V.L), fVarK2, 0, 8);
                        }
                        if (z13 && zArr3[c11] && !y()) {
                            z29 = false;
                            dVar2.f(dVar2.k(this.V.M), fVarK4, 0, 8);
                        } else {
                            z29 = false;
                        }
                    }
                    this.f66k = z29;
                    this.f68l = z29;
                    return;
                }
            }
            if (this.V != null) {
                if (w(0)) {
                    ((i) this.V).S(this, 0);
                    zX = true;
                } else {
                    zX = x();
                }
                if (w(1)) {
                    ((i) this.V).S(this, 1);
                    zY = true;
                } else {
                    zY = y();
                }
                if (zX && z14 && this.f64i0 != 8 && eVar3.f32f == null && eVar4.f32f == null) {
                    dVar2.f(dVar2.k(this.V.L), fVarK2, 0, 1);
                }
                if (!zY && z13 && this.f64i0 != 8 && eVar5.f32f == null && eVar6.f32f == null && eVar == null) {
                    dVar2.f(dVar2.k(this.V.M), fVarK4, 0, 1);
                }
                z16 = zY;
                z17 = zX;
            } else {
                eVar3 = eVar3;
                z16 = false;
                z17 = false;
            }
            i11 = this.W;
            i12 = this.f54d0;
            if (i11 >= i12) {
                i12 = i11;
            }
            i13 = this.X;
            z18 = z16;
            i14 = this.f56e0;
            if (i13 < i14) {
                i15 = i14;
            } else {
                i15 = i13;
            }
            aVarArr = this.U;
            aVar = aVarArr[0];
            aVar2 = a.f89c;
            if (aVar != aVar2) {
                z19 = true;
            } else {
                z19 = false;
            }
            aVar3 = aVarArr[1];
            if (aVar3 != aVar2) {
                z20 = true;
            } else {
                z20 = false;
            }
            i16 = this.Z;
            this.A = i16;
            f10 = this.Y;
            this.B = f10;
            i17 = this.f79r;
            i18 = this.f80s;
            if (f10 > 0.0f) {
                fVar = fVarK4;
                if (this.f64i0 != 8) {
                    if (aVar == aVar2 || i17 != 0) {
                        i19 = i17;
                    } else {
                        i19 = 3;
                    }
                    if (aVar3 == aVar2 || i18 != 0) {
                        i26 = i18;
                    } else {
                        i26 = 3;
                    }
                    if (aVar != aVar2 && aVar3 == aVar2) {
                        fVar2 = fVarK5;
                        if (i19 == 3 && i26 == 3) {
                            if (i16 == -1) {
                                if (z19 && !z20) {
                                    this.A = 0;
                                } else if (!z19 && z20) {
                                    this.A = 1;
                                    if (i16 == -1) {
                                        this.B = 1.0f / f10;
                                    }
                                }
                            }
                            if (this.A == 0 && (!eVar5.h() || !eVar6.h())) {
                                this.A = 1;
                            } else if (this.A == 1 && (!eVar3.h() || !eVar4.h())) {
                                this.A = 0;
                            }
                            if (this.A == -1 && (!eVar5.h() || !eVar6.h() || !eVar3.h() || !eVar4.h())) {
                                if (eVar5.h() && eVar6.h()) {
                                    this.A = 0;
                                } else if (eVar3.h() && eVar4.h()) {
                                    this.B = 1.0f / this.B;
                                    this.A = 1;
                                }
                            }
                            if (this.A == -1) {
                                int i30 = this.u;
                                if (i30 > 0 && this.f84x == 0) {
                                    this.A = 0;
                                } else if (i30 == 0 && this.f84x > 0) {
                                    this.B = 1.0f / this.B;
                                    this.A = 1;
                                }
                            }
                        }
                        z14 = z14;
                        z21 = true;
                        i20 = i26;
                        int[] iArr = this.f81t;
                        iArr[0] = i19;
                        iArr[1] = i20;
                        if (z21) {
                            int i31 = this.A;
                            i21 = -1;
                            boolean z31 = i31 != 0 || i31 == -1;
                            if (z21 || !((i25 = this.A) == 1 || i25 == i21)) {
                                z22 = false;
                            } else {
                                z22 = true;
                            }
                            if (aVarArr[0] == aVar4 || !(this instanceof i)) {
                                z23 = false;
                            } else {
                                z23 = true;
                            }
                            if (z23) {
                                i12 = 0;
                            }
                            eVar2 = this.Q;
                            boolean z32 = !eVar2.h();
                            boolean z33 = zArr[0];
                            boolean z34 = zArr[1];
                            i22 = this.f74o;
                            int[] iArr2 = this.C;
                            if (i22 == 2 && !this.f66k) {
                                if (z10 && (lVar = this.f53d) != null) {
                                    b0.f fVar7 = lVar.f4397h;
                                    z28 = z14;
                                    if (fVar7.j && lVar.f4398i.j) {
                                        if (z10) {
                                            dVar2.d(fVarK, fVar7.f4363g);
                                            dVar2.d(fVarK2, this.f53d.f4398i.f4363g);
                                            if (this.V != null && z28 && zArr3[0] && !x()) {
                                                dVar2.f(dVar2.k(this.V.L), fVarK2, 0, 8);
                                            }
                                        }
                                        z14 = z28;
                                    }
                                    if (z10 || (nVar = this.f55e) == null) {
                                        fVar3 = fVarK3;
                                        fVar4 = fVar;
                                        fVar5 = fVar2;
                                        i23 = 0;
                                        i24 = 8;
                                        c12 = 1;
                                        z26 = true;
                                    } else {
                                        b0.f fVar8 = nVar.f4397h;
                                        if (fVar8.j && nVar.f4398i.j) {
                                            int i32 = fVar8.f4363g;
                                            fVar3 = fVarK3;
                                            dVar2.d(fVar3, i32);
                                            fVar4 = fVar;
                                            dVar2.d(fVar4, this.f55e.f4398i.f4363g);
                                            fVar5 = fVar2;
                                            dVar2.d(fVar5, this.f55e.f4382k.f4363g);
                                            h hVar4 = this.V;
                                            if (hVar4 == null || z25 || !z13) {
                                                i23 = 0;
                                                i24 = 8;
                                                c12 = 1;
                                            } else {
                                                c12 = 1;
                                                if (zArr3[1]) {
                                                    i23 = 0;
                                                    i24 = 8;
                                                    dVar2.f(dVar2.k(hVar4.M), fVar4, 0, 8);
                                                } else {
                                                    i23 = 0;
                                                    i24 = 8;
                                                }
                                            }
                                            z26 = false;
                                        } else {
                                            fVar3 = fVarK3;
                                            fVar4 = fVar;
                                            fVar5 = fVar2;
                                            i23 = 0;
                                            i24 = 8;
                                            c12 = 1;
                                            z26 = true;
                                        }
                                    }
                                    if (this.f75p == 2) {
                                        z27 = false;
                                    } else {
                                        z27 = z26;
                                    }
                                    if (!z27 && !this.f68l) {
                                        boolean z35 = aVarArr[c12] == aVar4 && (this instanceof i);
                                        int i33 = z35 ? 0 : i15;
                                        h hVar5 = this.V;
                                        y.f fVarK6 = hVar5 != null ? dVar2.k(hVar5.M) : null;
                                        h hVar6 = this.V;
                                        y.f fVarK7 = hVar6 != null ? dVar2.k(hVar6.K) : null;
                                        int i34 = this.f52c0;
                                        if (i34 > 0 || this.f64i0 == i24) {
                                            e eVar8 = eVar;
                                            if (eVar8.f32f != null) {
                                                dVar2.e(fVar5, fVar3, i34, i24);
                                                dVar2.e(fVar5, dVar2.k(eVar8.f32f), eVar8.e(), i24);
                                                if (z13) {
                                                    dVar2.f(fVarK6, dVar2.k(eVar6), i23, 5);
                                                }
                                                z24 = false;
                                            } else if (this.f64i0 == i24) {
                                                dVar2.e(fVar5, fVar3, eVar8.e(), i24);
                                            } else {
                                                dVar2.e(fVar5, fVar3, i34, i24);
                                            }
                                        }
                                        dVar2 = dVar;
                                        d(dVar2, false, z13, z14, zArr3[c12], fVarK7, fVarK6, aVarArr[c12], z35, this.K, this.M, this.f50b0, i33, this.f56e0, iArr2[c12], this.f60g0, z22, aVarArr[0] == aVar2, z25, z17, z34, i20, i19, this.f84x, this.f85y, this.f86z, z24);
                                    }
                                    if (z21) {
                                        if (this.A == 1) {
                                            float f11 = this.B;
                                            y.b bVarL = dVar2.l();
                                            bVarL.f36937d.j(fVar4, -1.0f);
                                            bVarL.f36937d.j(fVar3, 1.0f);
                                            bVarL.f36937d.j(fVarK2, f11);
                                            bVarL.f36937d.j(fVarK, -f11);
                                            dVar2.c(bVarL);
                                        } else {
                                            y.f fVar9 = fVar3;
                                            float f12 = this.B;
                                            y.b bVarL2 = dVar2.l();
                                            bVarL2.f36937d.j(fVarK2, -1.0f);
                                            bVarL2.f36937d.j(fVarK, 1.0f);
                                            bVarL2.f36937d.j(fVar4, f12);
                                            bVarL2.f36937d.j(fVar9, -f12);
                                            dVar2.c(bVarL2);
                                        }
                                    }
                                    if (eVar2.h()) {
                                        e eVar9 = eVar2;
                                        h hVar7 = eVar9.f32f.f30d;
                                        float radians = (float) Math.toRadians(this.D + 90.0f);
                                        int iE = eVar9.e();
                                        e.a aVar5 = e.a.f36a;
                                        y.f fVarK8 = dVar2.k(i(aVar5));
                                        e.a aVar6 = e.a.f37b;
                                        y.f fVarK9 = dVar2.k(i(aVar6));
                                        e.a aVar7 = e.a.f38c;
                                        y.f fVarK10 = dVar2.k(i(aVar7));
                                        e.a aVar8 = e.a.f39d;
                                        y.f fVarK11 = dVar2.k(i(aVar8));
                                        y.f fVarK12 = dVar2.k(hVar7.i(aVar5));
                                        y.f fVarK13 = dVar2.k(hVar7.i(aVar6));
                                        y.f fVarK14 = dVar2.k(hVar7.i(aVar7));
                                        y.f fVarK15 = dVar2.k(hVar7.i(aVar8));
                                        y.b bVarL3 = dVar2.l();
                                        double d10 = radians;
                                        double dSin = Math.sin(d10);
                                        double d11 = iE;
                                        bVarL3.f36937d.j(fVarK13, 0.5f);
                                        bVarL3.f36937d.j(fVarK15, 0.5f);
                                        bVarL3.f36937d.j(fVarK9, -0.5f);
                                        bVarL3.f36937d.j(fVarK11, -0.5f);
                                        bVarL3.f36935b = -((float) (dSin * d11));
                                        dVar2.c(bVarL3);
                                        y.b bVarL4 = dVar2.l();
                                        float fCos = (float) (Math.cos(d10) * d11);
                                        bVarL4.f36937d.j(fVarK12, 0.5f);
                                        bVarL4.f36937d.j(fVarK14, 0.5f);
                                        bVarL4.f36937d.j(fVarK8, -0.5f);
                                        bVarL4.f36937d.j(fVarK10, -0.5f);
                                        bVarL4.f36935b = -fCos;
                                        dVar2.c(bVarL4);
                                    }
                                    this.f66k = false;
                                    this.f68l = false;
                                }
                                z28 = z14;
                                h hVar8 = this.V;
                                y.f fVarK16 = hVar8 != null ? dVar2.k(hVar8.L) : null;
                                h hVar9 = this.V;
                                y.f fVarK17 = hVar9 != null ? dVar2.k(hVar9.J) : null;
                                i19 = i19;
                                boolean z36 = z17;
                                z24 = z32;
                                eVar2 = eVar2;
                                iArr2 = iArr2;
                                fVarK = fVarK;
                                aVar2 = aVar2;
                                eVar = eVar;
                                boolean z37 = z28;
                                fVarK2 = fVarK2;
                                aVar4 = aVar4;
                                dVar2 = dVar;
                                d(dVar2, true, z37, z13, zArr3[0], fVarK17, fVarK16, aVarArr[0], z23, this.J, this.L, this.f48a0, i12, this.f54d0, iArr2[0], this.f58f0, z31, aVarArr[1] == aVar2, z36, z18, z33, i19, i20, this.u, this.f82v, this.f83w, z24);
                                z14 = z37;
                                z25 = z18;
                                z17 = z36;
                                z13 = z13;
                                if (z10) {
                                    fVar3 = fVarK3;
                                    fVar4 = fVar;
                                    fVar5 = fVar2;
                                    i23 = 0;
                                    i24 = 8;
                                    c12 = 1;
                                    z26 = true;
                                } else {
                                    fVar3 = fVarK3;
                                    fVar4 = fVar;
                                    fVar5 = fVar2;
                                    i23 = 0;
                                    i24 = 8;
                                    c12 = 1;
                                    z26 = true;
                                }
                                if (this.f75p == 2) {
                                    z27 = false;
                                } else {
                                    z27 = z26;
                                }
                                if (!z27) {
                                }
                                if (z21) {
                                    if (this.A == 1) {
                                        float f13 = this.B;
                                        y.b bVarL5 = dVar2.l();
                                        bVarL5.f36937d.j(fVar4, -1.0f);
                                        bVarL5.f36937d.j(fVar3, 1.0f);
                                        bVarL5.f36937d.j(fVarK2, f13);
                                        bVarL5.f36937d.j(fVarK, -f13);
                                        dVar2.c(bVarL5);
                                    } else {
                                        y.f fVar10 = fVar3;
                                        float f14 = this.B;
                                        y.b bVarL6 = dVar2.l();
                                        bVarL6.f36937d.j(fVarK2, -1.0f);
                                        bVarL6.f36937d.j(fVarK, 1.0f);
                                        bVarL6.f36937d.j(fVar4, f14);
                                        bVarL6.f36937d.j(fVar10, -f14);
                                        dVar2.c(bVarL6);
                                    }
                                }
                                if (eVar2.h()) {
                                    e eVar10 = eVar2;
                                    h hVar10 = eVar10.f32f.f30d;
                                    float radians2 = (float) Math.toRadians(this.D + 90.0f);
                                    int iE2 = eVar10.e();
                                    e.a aVar9 = e.a.f36a;
                                    y.f fVarK18 = dVar2.k(i(aVar9));
                                    e.a aVar10 = e.a.f37b;
                                    y.f fVarK19 = dVar2.k(i(aVar10));
                                    e.a aVar11 = e.a.f38c;
                                    y.f fVarK110 = dVar2.k(i(aVar11));
                                    e.a aVar12 = e.a.f39d;
                                    y.f fVarK111 = dVar2.k(i(aVar12));
                                    y.f fVarK112 = dVar2.k(hVar10.i(aVar9));
                                    y.f fVarK113 = dVar2.k(hVar10.i(aVar10));
                                    y.f fVarK114 = dVar2.k(hVar10.i(aVar11));
                                    y.f fVarK115 = dVar2.k(hVar10.i(aVar12));
                                    y.b bVarL7 = dVar2.l();
                                    double d12 = radians2;
                                    double dSin2 = Math.sin(d12);
                                    double d13 = iE2;
                                    bVarL7.f36937d.j(fVarK113, 0.5f);
                                    bVarL7.f36937d.j(fVarK115, 0.5f);
                                    bVarL7.f36937d.j(fVarK19, -0.5f);
                                    bVarL7.f36937d.j(fVarK111, -0.5f);
                                    bVarL7.f36935b = -((float) (dSin2 * d13));
                                    dVar2.c(bVarL7);
                                    y.b bVarL8 = dVar2.l();
                                    float fCos2 = (float) (Math.cos(d12) * d13);
                                    bVarL8.f36937d.j(fVarK112, 0.5f);
                                    bVarL8.f36937d.j(fVarK114, 0.5f);
                                    bVarL8.f36937d.j(fVarK18, -0.5f);
                                    bVarL8.f36937d.j(fVarK110, -0.5f);
                                    bVarL8.f36935b = -fCos2;
                                    dVar2.c(bVarL8);
                                }
                                this.f66k = false;
                                this.f68l = false;
                            }
                            z25 = z18;
                            z24 = z32;
                            if (z10) {
                                fVar3 = fVarK3;
                                fVar4 = fVar;
                                fVar5 = fVar2;
                                i23 = 0;
                                i24 = 8;
                                c12 = 1;
                                z26 = true;
                            } else {
                                fVar3 = fVarK3;
                                fVar4 = fVar;
                                fVar5 = fVar2;
                                i23 = 0;
                                i24 = 8;
                                c12 = 1;
                                z26 = true;
                            }
                            if (this.f75p == 2) {
                                z27 = false;
                            } else {
                                z27 = z26;
                            }
                            if (!z27) {
                            }
                            if (z21) {
                                if (this.A == 1) {
                                    float f15 = this.B;
                                    y.b bVarL9 = dVar2.l();
                                    bVarL9.f36937d.j(fVar4, -1.0f);
                                    bVarL9.f36937d.j(fVar3, 1.0f);
                                    bVarL9.f36937d.j(fVarK2, f15);
                                    bVarL9.f36937d.j(fVarK, -f15);
                                    dVar2.c(bVarL9);
                                } else {
                                    y.f fVar11 = fVar3;
                                    float f16 = this.B;
                                    y.b bVarL10 = dVar2.l();
                                    bVarL10.f36937d.j(fVarK2, -1.0f);
                                    bVarL10.f36937d.j(fVarK, 1.0f);
                                    bVarL10.f36937d.j(fVar4, f16);
                                    bVarL10.f36937d.j(fVar11, -f16);
                                    dVar2.c(bVarL10);
                                }
                            }
                            if (eVar2.h()) {
                                e eVar11 = eVar2;
                                h hVar11 = eVar11.f32f.f30d;
                                float radians3 = (float) Math.toRadians(this.D + 90.0f);
                                int iE3 = eVar11.e();
                                e.a aVar13 = e.a.f36a;
                                y.f fVarK116 = dVar2.k(i(aVar13));
                                e.a aVar14 = e.a.f37b;
                                y.f fVarK117 = dVar2.k(i(aVar14));
                                e.a aVar15 = e.a.f38c;
                                y.f fVarK118 = dVar2.k(i(aVar15));
                                e.a aVar16 = e.a.f39d;
                                y.f fVarK119 = dVar2.k(i(aVar16));
                                y.f fVarK1110 = dVar2.k(hVar11.i(aVar13));
                                y.f fVarK1111 = dVar2.k(hVar11.i(aVar14));
                                y.f fVarK1112 = dVar2.k(hVar11.i(aVar15));
                                y.f fVarK1113 = dVar2.k(hVar11.i(aVar16));
                                y.b bVarL11 = dVar2.l();
                                double d14 = radians3;
                                double dSin3 = Math.sin(d14);
                                double d15 = iE3;
                                bVarL11.f36937d.j(fVarK1111, 0.5f);
                                bVarL11.f36937d.j(fVarK1113, 0.5f);
                                bVarL11.f36937d.j(fVarK117, -0.5f);
                                bVarL11.f36937d.j(fVarK119, -0.5f);
                                bVarL11.f36935b = -((float) (dSin3 * d15));
                                dVar2.c(bVarL11);
                                y.b bVarL12 = dVar2.l();
                                float fCos3 = (float) (Math.cos(d14) * d15);
                                bVarL12.f36937d.j(fVarK1110, 0.5f);
                                bVarL12.f36937d.j(fVarK1112, 0.5f);
                                bVarL12.f36937d.j(fVarK116, -0.5f);
                                bVarL12.f36937d.j(fVarK118, -0.5f);
                                bVarL12.f36935b = -fCos3;
                                dVar2.c(bVarL12);
                            }
                            this.f66k = false;
                            this.f68l = false;
                        }
                        i21 = -1;
                        if (z21) {
                            z22 = false;
                        } else {
                            z22 = false;
                        }
                        if (aVarArr[0] == aVar4) {
                            z23 = false;
                        } else {
                            z23 = false;
                        }
                        if (z23) {
                            i12 = 0;
                        }
                        eVar2 = this.Q;
                        boolean z38 = !eVar2.h();
                        boolean z39 = zArr[0];
                        boolean z310 = zArr[1];
                        i22 = this.f74o;
                        int[] iArr3 = this.C;
                        if (i22 == 2) {
                            z25 = z18;
                            z24 = z38;
                        } else {
                            z25 = z18;
                            z24 = z38;
                        }
                        if (z10) {
                            fVar3 = fVarK3;
                            fVar4 = fVar;
                            fVar5 = fVar2;
                            i23 = 0;
                            i24 = 8;
                            c12 = 1;
                            z26 = true;
                        } else {
                            fVar3 = fVarK3;
                            fVar4 = fVar;
                            fVar5 = fVar2;
                            i23 = 0;
                            i24 = 8;
                            c12 = 1;
                            z26 = true;
                        }
                        if (this.f75p == 2) {
                            z27 = false;
                        } else {
                            z27 = z26;
                        }
                        if (!z27) {
                        }
                        if (z21) {
                            if (this.A == 1) {
                                float f17 = this.B;
                                y.b bVarL13 = dVar2.l();
                                bVarL13.f36937d.j(fVar4, -1.0f);
                                bVarL13.f36937d.j(fVar3, 1.0f);
                                bVarL13.f36937d.j(fVarK2, f17);
                                bVarL13.f36937d.j(fVarK, -f17);
                                dVar2.c(bVarL13);
                            } else {
                                y.f fVar12 = fVar3;
                                float f18 = this.B;
                                y.b bVarL14 = dVar2.l();
                                bVarL14.f36937d.j(fVarK2, -1.0f);
                                bVarL14.f36937d.j(fVarK, 1.0f);
                                bVarL14.f36937d.j(fVar4, f18);
                                bVarL14.f36937d.j(fVar12, -f18);
                                dVar2.c(bVarL14);
                            }
                        }
                        if (eVar2.h()) {
                            e eVar12 = eVar2;
                            h hVar12 = eVar12.f32f.f30d;
                            float radians4 = (float) Math.toRadians(this.D + 90.0f);
                            int iE4 = eVar12.e();
                            e.a aVar17 = e.a.f36a;
                            y.f fVarK1114 = dVar2.k(i(aVar17));
                            e.a aVar18 = e.a.f37b;
                            y.f fVarK1115 = dVar2.k(i(aVar18));
                            e.a aVar19 = e.a.f38c;
                            y.f fVarK1116 = dVar2.k(i(aVar19));
                            e.a aVar110 = e.a.f39d;
                            y.f fVarK1117 = dVar2.k(i(aVar110));
                            y.f fVarK1118 = dVar2.k(hVar12.i(aVar17));
                            y.f fVarK1119 = dVar2.k(hVar12.i(aVar18));
                            y.f fVarK11110 = dVar2.k(hVar12.i(aVar19));
                            y.f fVarK11111 = dVar2.k(hVar12.i(aVar110));
                            y.b bVarL15 = dVar2.l();
                            double d16 = radians4;
                            double dSin4 = Math.sin(d16);
                            double d17 = iE4;
                            bVarL15.f36937d.j(fVarK1119, 0.5f);
                            bVarL15.f36937d.j(fVarK11111, 0.5f);
                            bVarL15.f36937d.j(fVarK1115, -0.5f);
                            bVarL15.f36937d.j(fVarK1117, -0.5f);
                            bVarL15.f36935b = -((float) (dSin4 * d17));
                            dVar2.c(bVarL15);
                            y.b bVarL16 = dVar2.l();
                            float fCos4 = (float) (Math.cos(d16) * d17);
                            bVarL16.f36937d.j(fVarK1118, 0.5f);
                            bVarL16.f36937d.j(fVarK11110, 0.5f);
                            bVarL16.f36937d.j(fVarK1114, -0.5f);
                            bVarL16.f36937d.j(fVarK1116, -0.5f);
                            bVarL16.f36935b = -fCos4;
                            dVar2.c(bVarL16);
                        }
                        this.f66k = false;
                        this.f68l = false;
                    }
                    fVar2 = fVarK5;
                    if (aVar == aVar2 || i19 != 3) {
                        if (aVar3 == aVar2 && i26 == 3) {
                            this.A = 1;
                            if (i16 == -1) {
                                this.B = 1.0f / f10;
                            }
                            i15 = (int) (this.B * i11);
                            if (aVar != aVar2) {
                                i20 = 4;
                            }
                        }
                        z14 = z14;
                        z21 = true;
                    } else {
                        this.A = 0;
                        i12 = (int) (i13 * f10);
                        z14 = z14;
                        if (aVar3 != aVar2) {
                            i19 = 4;
                            z21 = false;
                        } else {
                            z21 = true;
                        }
                    }
                    i20 = i26;
                    int[] iArr4 = this.f81t;
                    iArr4[0] = i19;
                    iArr4[1] = i20;
                    if (z21) {
                        int i35 = this.A;
                        i21 = -1;
                        if (i35 != 0) {
                        }
                        if (z21) {
                            z22 = false;
                        } else {
                            z22 = false;
                        }
                        if (aVarArr[0] == aVar4) {
                            z23 = false;
                        } else {
                            z23 = false;
                        }
                        if (z23) {
                            i12 = 0;
                        }
                        eVar2 = this.Q;
                        boolean z311 = !eVar2.h();
                        boolean z312 = zArr[0];
                        boolean z313 = zArr[1];
                        i22 = this.f74o;
                        int[] iArr5 = this.C;
                        if (i22 == 2) {
                            z25 = z18;
                            z24 = z311;
                        } else {
                            z25 = z18;
                            z24 = z311;
                        }
                        if (z10) {
                            fVar3 = fVarK3;
                            fVar4 = fVar;
                            fVar5 = fVar2;
                            i23 = 0;
                            i24 = 8;
                            c12 = 1;
                            z26 = true;
                        } else {
                            fVar3 = fVarK3;
                            fVar4 = fVar;
                            fVar5 = fVar2;
                            i23 = 0;
                            i24 = 8;
                            c12 = 1;
                            z26 = true;
                        }
                        if (this.f75p == 2) {
                            z27 = false;
                        } else {
                            z27 = z26;
                        }
                        if (!z27) {
                        }
                        if (z21) {
                            if (this.A == 1) {
                                float f19 = this.B;
                                y.b bVarL17 = dVar2.l();
                                bVarL17.f36937d.j(fVar4, -1.0f);
                                bVarL17.f36937d.j(fVar3, 1.0f);
                                bVarL17.f36937d.j(fVarK2, f19);
                                bVarL17.f36937d.j(fVarK, -f19);
                                dVar2.c(bVarL17);
                            } else {
                                y.f fVar13 = fVar3;
                                float f110 = this.B;
                                y.b bVarL18 = dVar2.l();
                                bVarL18.f36937d.j(fVarK2, -1.0f);
                                bVarL18.f36937d.j(fVarK, 1.0f);
                                bVarL18.f36937d.j(fVar4, f110);
                                bVarL18.f36937d.j(fVar13, -f110);
                                dVar2.c(bVarL18);
                            }
                        }
                        if (eVar2.h()) {
                            e eVar13 = eVar2;
                            h hVar13 = eVar13.f32f.f30d;
                            float radians5 = (float) Math.toRadians(this.D + 90.0f);
                            int iE5 = eVar13.e();
                            e.a aVar111 = e.a.f36a;
                            y.f fVarK11112 = dVar2.k(i(aVar111));
                            e.a aVar112 = e.a.f37b;
                            y.f fVarK11113 = dVar2.k(i(aVar112));
                            e.a aVar113 = e.a.f38c;
                            y.f fVarK11114 = dVar2.k(i(aVar113));
                            e.a aVar114 = e.a.f39d;
                            y.f fVarK11115 = dVar2.k(i(aVar114));
                            y.f fVarK11116 = dVar2.k(hVar13.i(aVar111));
                            y.f fVarK11117 = dVar2.k(hVar13.i(aVar112));
                            y.f fVarK11118 = dVar2.k(hVar13.i(aVar113));
                            y.f fVarK11119 = dVar2.k(hVar13.i(aVar114));
                            y.b bVarL19 = dVar2.l();
                            double d18 = radians5;
                            double dSin5 = Math.sin(d18);
                            double d19 = iE5;
                            bVarL19.f36937d.j(fVarK11117, 0.5f);
                            bVarL19.f36937d.j(fVarK11119, 0.5f);
                            bVarL19.f36937d.j(fVarK11113, -0.5f);
                            bVarL19.f36937d.j(fVarK11115, -0.5f);
                            bVarL19.f36935b = -((float) (dSin5 * d19));
                            dVar2.c(bVarL19);
                            y.b bVarL110 = dVar2.l();
                            float fCos5 = (float) (Math.cos(d18) * d19);
                            bVarL110.f36937d.j(fVarK11116, 0.5f);
                            bVarL110.f36937d.j(fVarK11118, 0.5f);
                            bVarL110.f36937d.j(fVarK11112, -0.5f);
                            bVarL110.f36937d.j(fVarK11114, -0.5f);
                            bVarL110.f36935b = -fCos5;
                            dVar2.c(bVarL110);
                        }
                        this.f66k = false;
                        this.f68l = false;
                    }
                    i21 = -1;
                    if (z21) {
                        z22 = false;
                    } else {
                        z22 = false;
                    }
                    if (aVarArr[0] == aVar4) {
                        z23 = false;
                    } else {
                        z23 = false;
                    }
                    if (z23) {
                        i12 = 0;
                    }
                    eVar2 = this.Q;
                    boolean z314 = !eVar2.h();
                    boolean z315 = zArr[0];
                    boolean z316 = zArr[1];
                    i22 = this.f74o;
                    int[] iArr6 = this.C;
                    if (i22 == 2) {
                        z25 = z18;
                        z24 = z314;
                    } else {
                        z25 = z18;
                        z24 = z314;
                    }
                    if (z10) {
                        fVar3 = fVarK3;
                        fVar4 = fVar;
                        fVar5 = fVar2;
                        i23 = 0;
                        i24 = 8;
                        c12 = 1;
                        z26 = true;
                    } else {
                        fVar3 = fVarK3;
                        fVar4 = fVar;
                        fVar5 = fVar2;
                        i23 = 0;
                        i24 = 8;
                        c12 = 1;
                        z26 = true;
                    }
                    if (this.f75p == 2) {
                        z27 = false;
                    } else {
                        z27 = z26;
                    }
                    if (!z27) {
                    }
                    if (z21) {
                        if (this.A == 1) {
                            float f111 = this.B;
                            y.b bVarL111 = dVar2.l();
                            bVarL111.f36937d.j(fVar4, -1.0f);
                            bVarL111.f36937d.j(fVar3, 1.0f);
                            bVarL111.f36937d.j(fVarK2, f111);
                            bVarL111.f36937d.j(fVarK, -f111);
                            dVar2.c(bVarL111);
                        } else {
                            y.f fVar14 = fVar3;
                            float f112 = this.B;
                            y.b bVarL112 = dVar2.l();
                            bVarL112.f36937d.j(fVarK2, -1.0f);
                            bVarL112.f36937d.j(fVarK, 1.0f);
                            bVarL112.f36937d.j(fVar4, f112);
                            bVarL112.f36937d.j(fVar14, -f112);
                            dVar2.c(bVarL112);
                        }
                    }
                    if (eVar2.h()) {
                        e eVar14 = eVar2;
                        h hVar14 = eVar14.f32f.f30d;
                        float radians6 = (float) Math.toRadians(this.D + 90.0f);
                        int iE6 = eVar14.e();
                        e.a aVar115 = e.a.f36a;
                        y.f fVarK111110 = dVar2.k(i(aVar115));
                        e.a aVar116 = e.a.f37b;
                        y.f fVarK111111 = dVar2.k(i(aVar116));
                        e.a aVar117 = e.a.f38c;
                        y.f fVarK111112 = dVar2.k(i(aVar117));
                        e.a aVar118 = e.a.f39d;
                        y.f fVarK111113 = dVar2.k(i(aVar118));
                        y.f fVarK111114 = dVar2.k(hVar14.i(aVar115));
                        y.f fVarK111115 = dVar2.k(hVar14.i(aVar116));
                        y.f fVarK111116 = dVar2.k(hVar14.i(aVar117));
                        y.f fVarK111117 = dVar2.k(hVar14.i(aVar118));
                        y.b bVarL113 = dVar2.l();
                        double d110 = radians6;
                        double dSin6 = Math.sin(d110);
                        double d111 = iE6;
                        bVarL113.f36937d.j(fVarK111115, 0.5f);
                        bVarL113.f36937d.j(fVarK111117, 0.5f);
                        bVarL113.f36937d.j(fVarK111111, -0.5f);
                        bVarL113.f36937d.j(fVarK111113, -0.5f);
                        bVarL113.f36935b = -((float) (dSin6 * d111));
                        dVar2.c(bVarL113);
                        y.b bVarL114 = dVar2.l();
                        float fCos6 = (float) (Math.cos(d110) * d111);
                        bVarL114.f36937d.j(fVarK111114, 0.5f);
                        bVarL114.f36937d.j(fVarK111116, 0.5f);
                        bVarL114.f36937d.j(fVarK111110, -0.5f);
                        bVarL114.f36937d.j(fVarK111112, -0.5f);
                        bVarL114.f36935b = -fCos6;
                        dVar2.c(bVarL114);
                    }
                    this.f66k = false;
                    this.f68l = false;
                }
                z21 = false;
                int[] iArr7 = this.f81t;
                iArr7[0] = i19;
                iArr7[1] = i20;
                if (z21) {
                    int i36 = this.A;
                    i21 = -1;
                    if (i36 != 0) {
                    }
                    if (z21) {
                        z22 = false;
                    } else {
                        z22 = false;
                    }
                    if (aVarArr[0] == aVar4) {
                        z23 = false;
                    } else {
                        z23 = false;
                    }
                    if (z23) {
                        i12 = 0;
                    }
                    eVar2 = this.Q;
                    boolean z317 = !eVar2.h();
                    boolean z318 = zArr[0];
                    boolean z319 = zArr[1];
                    i22 = this.f74o;
                    int[] iArr8 = this.C;
                    if (i22 == 2) {
                        z25 = z18;
                        z24 = z317;
                    } else {
                        z25 = z18;
                        z24 = z317;
                    }
                    if (z10) {
                        fVar3 = fVarK3;
                        fVar4 = fVar;
                        fVar5 = fVar2;
                        i23 = 0;
                        i24 = 8;
                        c12 = 1;
                        z26 = true;
                    } else {
                        fVar3 = fVarK3;
                        fVar4 = fVar;
                        fVar5 = fVar2;
                        i23 = 0;
                        i24 = 8;
                        c12 = 1;
                        z26 = true;
                    }
                    if (this.f75p == 2) {
                        z27 = false;
                    } else {
                        z27 = z26;
                    }
                    if (!z27) {
                    }
                    if (z21) {
                        if (this.A == 1) {
                            float f113 = this.B;
                            y.b bVarL115 = dVar2.l();
                            bVarL115.f36937d.j(fVar4, -1.0f);
                            bVarL115.f36937d.j(fVar3, 1.0f);
                            bVarL115.f36937d.j(fVarK2, f113);
                            bVarL115.f36937d.j(fVarK, -f113);
                            dVar2.c(bVarL115);
                        } else {
                            y.f fVar15 = fVar3;
                            float f114 = this.B;
                            y.b bVarL116 = dVar2.l();
                            bVarL116.f36937d.j(fVarK2, -1.0f);
                            bVarL116.f36937d.j(fVarK, 1.0f);
                            bVarL116.f36937d.j(fVar4, f114);
                            bVarL116.f36937d.j(fVar15, -f114);
                            dVar2.c(bVarL116);
                        }
                    }
                    if (eVar2.h()) {
                        e eVar15 = eVar2;
                        h hVar15 = eVar15.f32f.f30d;
                        float radians7 = (float) Math.toRadians(this.D + 90.0f);
                        int iE7 = eVar15.e();
                        e.a aVar119 = e.a.f36a;
                        y.f fVarK111118 = dVar2.k(i(aVar119));
                        e.a aVar1110 = e.a.f37b;
                        y.f fVarK111119 = dVar2.k(i(aVar1110));
                        e.a aVar1111 = e.a.f38c;
                        y.f fVarK1111110 = dVar2.k(i(aVar1111));
                        e.a aVar1112 = e.a.f39d;
                        y.f fVarK1111111 = dVar2.k(i(aVar1112));
                        y.f fVarK1111112 = dVar2.k(hVar15.i(aVar119));
                        y.f fVarK1111113 = dVar2.k(hVar15.i(aVar1110));
                        y.f fVarK1111114 = dVar2.k(hVar15.i(aVar1111));
                        y.f fVarK1111115 = dVar2.k(hVar15.i(aVar1112));
                        y.b bVarL117 = dVar2.l();
                        double d112 = radians7;
                        double dSin7 = Math.sin(d112);
                        double d113 = iE7;
                        bVarL117.f36937d.j(fVarK1111113, 0.5f);
                        bVarL117.f36937d.j(fVarK1111115, 0.5f);
                        bVarL117.f36937d.j(fVarK111119, -0.5f);
                        bVarL117.f36937d.j(fVarK1111111, -0.5f);
                        bVarL117.f36935b = -((float) (dSin7 * d113));
                        dVar2.c(bVarL117);
                        y.b bVarL118 = dVar2.l();
                        float fCos7 = (float) (Math.cos(d112) * d113);
                        bVarL118.f36937d.j(fVarK1111112, 0.5f);
                        bVarL118.f36937d.j(fVarK1111114, 0.5f);
                        bVarL118.f36937d.j(fVarK111118, -0.5f);
                        bVarL118.f36937d.j(fVarK1111110, -0.5f);
                        bVarL118.f36935b = -fCos7;
                        dVar2.c(bVarL118);
                    }
                    this.f66k = false;
                    this.f68l = false;
                }
                i21 = -1;
                if (z21) {
                    z22 = false;
                } else {
                    z22 = false;
                }
                if (aVarArr[0] == aVar4) {
                    z23 = false;
                } else {
                    z23 = false;
                }
                if (z23) {
                    i12 = 0;
                }
                eVar2 = this.Q;
                boolean z3110 = !eVar2.h();
                boolean z3111 = zArr[0];
                boolean z3112 = zArr[1];
                i22 = this.f74o;
                int[] iArr9 = this.C;
                if (i22 == 2) {
                    z25 = z18;
                    z24 = z3110;
                } else {
                    z25 = z18;
                    z24 = z3110;
                }
                if (z10) {
                    fVar3 = fVarK3;
                    fVar4 = fVar;
                    fVar5 = fVar2;
                    i23 = 0;
                    i24 = 8;
                    c12 = 1;
                    z26 = true;
                } else {
                    fVar3 = fVarK3;
                    fVar4 = fVar;
                    fVar5 = fVar2;
                    i23 = 0;
                    i24 = 8;
                    c12 = 1;
                    z26 = true;
                }
                if (this.f75p == 2) {
                    z27 = false;
                } else {
                    z27 = z26;
                }
                if (!z27) {
                }
                if (z21) {
                    if (this.A == 1) {
                        float f115 = this.B;
                        y.b bVarL119 = dVar2.l();
                        bVarL119.f36937d.j(fVar4, -1.0f);
                        bVarL119.f36937d.j(fVar3, 1.0f);
                        bVarL119.f36937d.j(fVarK2, f115);
                        bVarL119.f36937d.j(fVarK, -f115);
                        dVar2.c(bVarL119);
                    } else {
                        y.f fVar16 = fVar3;
                        float f116 = this.B;
                        y.b bVarL1110 = dVar2.l();
                        bVarL1110.f36937d.j(fVarK2, -1.0f);
                        bVarL1110.f36937d.j(fVarK, 1.0f);
                        bVarL1110.f36937d.j(fVar4, f116);
                        bVarL1110.f36937d.j(fVar16, -f116);
                        dVar2.c(bVarL1110);
                    }
                }
                if (eVar2.h()) {
                    e eVar16 = eVar2;
                    h hVar16 = eVar16.f32f.f30d;
                    float radians8 = (float) Math.toRadians(this.D + 90.0f);
                    int iE8 = eVar16.e();
                    e.a aVar1113 = e.a.f36a;
                    y.f fVarK1111116 = dVar2.k(i(aVar1113));
                    e.a aVar1114 = e.a.f37b;
                    y.f fVarK1111117 = dVar2.k(i(aVar1114));
                    e.a aVar1115 = e.a.f38c;
                    y.f fVarK1111118 = dVar2.k(i(aVar1115));
                    e.a aVar1116 = e.a.f39d;
                    y.f fVarK1111119 = dVar2.k(i(aVar1116));
                    y.f fVarK11111110 = dVar2.k(hVar16.i(aVar1113));
                    y.f fVarK11111111 = dVar2.k(hVar16.i(aVar1114));
                    y.f fVarK11111112 = dVar2.k(hVar16.i(aVar1115));
                    y.f fVarK11111113 = dVar2.k(hVar16.i(aVar1116));
                    y.b bVarL1111 = dVar2.l();
                    double d114 = radians8;
                    double dSin8 = Math.sin(d114);
                    double d115 = iE8;
                    bVarL1111.f36937d.j(fVarK11111111, 0.5f);
                    bVarL1111.f36937d.j(fVarK11111113, 0.5f);
                    bVarL1111.f36937d.j(fVarK1111117, -0.5f);
                    bVarL1111.f36937d.j(fVarK1111119, -0.5f);
                    bVarL1111.f36935b = -((float) (dSin8 * d115));
                    dVar2.c(bVarL1111);
                    y.b bVarL1112 = dVar2.l();
                    float fCos8 = (float) (Math.cos(d114) * d115);
                    bVarL1112.f36937d.j(fVarK11111110, 0.5f);
                    bVarL1112.f36937d.j(fVarK11111112, 0.5f);
                    bVarL1112.f36937d.j(fVarK1111116, -0.5f);
                    bVarL1112.f36937d.j(fVarK1111118, -0.5f);
                    bVarL1112.f36935b = -fCos8;
                    dVar2.c(bVarL1112);
                }
                this.f66k = false;
                this.f68l = false;
            }
            fVar = fVarK4;
            fVar2 = fVarK5;
            i19 = i17;
            i20 = i18;
            z21 = false;
            int[] iArr10 = this.f81t;
            iArr10[0] = i19;
            iArr10[1] = i20;
            if (z21) {
                int i37 = this.A;
                i21 = -1;
                if (i37 != 0) {
                }
                if (z21) {
                    z22 = false;
                } else {
                    z22 = false;
                }
                if (aVarArr[0] == aVar4) {
                    z23 = false;
                } else {
                    z23 = false;
                }
                if (z23) {
                    i12 = 0;
                }
                eVar2 = this.Q;
                boolean z3113 = !eVar2.h();
                boolean z3114 = zArr[0];
                boolean z3115 = zArr[1];
                i22 = this.f74o;
                int[] iArr11 = this.C;
                if (i22 == 2) {
                    z25 = z18;
                    z24 = z3113;
                } else {
                    z25 = z18;
                    z24 = z3113;
                }
                if (z10) {
                    fVar3 = fVarK3;
                    fVar4 = fVar;
                    fVar5 = fVar2;
                    i23 = 0;
                    i24 = 8;
                    c12 = 1;
                    z26 = true;
                } else {
                    fVar3 = fVarK3;
                    fVar4 = fVar;
                    fVar5 = fVar2;
                    i23 = 0;
                    i24 = 8;
                    c12 = 1;
                    z26 = true;
                }
                if (this.f75p == 2) {
                    z27 = false;
                } else {
                    z27 = z26;
                }
                if (!z27) {
                }
                if (z21) {
                    if (this.A == 1) {
                        float f117 = this.B;
                        y.b bVarL1113 = dVar2.l();
                        bVarL1113.f36937d.j(fVar4, -1.0f);
                        bVarL1113.f36937d.j(fVar3, 1.0f);
                        bVarL1113.f36937d.j(fVarK2, f117);
                        bVarL1113.f36937d.j(fVarK, -f117);
                        dVar2.c(bVarL1113);
                    } else {
                        y.f fVar17 = fVar3;
                        float f118 = this.B;
                        y.b bVarL1114 = dVar2.l();
                        bVarL1114.f36937d.j(fVarK2, -1.0f);
                        bVarL1114.f36937d.j(fVarK, 1.0f);
                        bVarL1114.f36937d.j(fVar4, f118);
                        bVarL1114.f36937d.j(fVar17, -f118);
                        dVar2.c(bVarL1114);
                    }
                }
                if (eVar2.h()) {
                    e eVar17 = eVar2;
                    h hVar17 = eVar17.f32f.f30d;
                    float radians9 = (float) Math.toRadians(this.D + 90.0f);
                    int iE9 = eVar17.e();
                    e.a aVar1117 = e.a.f36a;
                    y.f fVarK11111114 = dVar2.k(i(aVar1117));
                    e.a aVar1118 = e.a.f37b;
                    y.f fVarK11111115 = dVar2.k(i(aVar1118));
                    e.a aVar1119 = e.a.f38c;
                    y.f fVarK11111116 = dVar2.k(i(aVar1119));
                    e.a aVar11110 = e.a.f39d;
                    y.f fVarK11111117 = dVar2.k(i(aVar11110));
                    y.f fVarK11111118 = dVar2.k(hVar17.i(aVar1117));
                    y.f fVarK11111119 = dVar2.k(hVar17.i(aVar1118));
                    y.f fVarK111111110 = dVar2.k(hVar17.i(aVar1119));
                    y.f fVarK111111111 = dVar2.k(hVar17.i(aVar11110));
                    y.b bVarL1115 = dVar2.l();
                    double d116 = radians9;
                    double dSin9 = Math.sin(d116);
                    double d117 = iE9;
                    bVarL1115.f36937d.j(fVarK11111119, 0.5f);
                    bVarL1115.f36937d.j(fVarK111111111, 0.5f);
                    bVarL1115.f36937d.j(fVarK11111115, -0.5f);
                    bVarL1115.f36937d.j(fVarK11111117, -0.5f);
                    bVarL1115.f36935b = -((float) (dSin9 * d117));
                    dVar2.c(bVarL1115);
                    y.b bVarL1116 = dVar2.l();
                    float fCos9 = (float) (Math.cos(d116) * d117);
                    bVarL1116.f36937d.j(fVarK11111118, 0.5f);
                    bVarL1116.f36937d.j(fVarK111111110, 0.5f);
                    bVarL1116.f36937d.j(fVarK11111114, -0.5f);
                    bVarL1116.f36937d.j(fVarK11111116, -0.5f);
                    bVarL1116.f36935b = -fCos9;
                    dVar2.c(bVarL1116);
                }
                this.f66k = false;
                this.f68l = false;
            }
            i21 = -1;
            if (z21) {
                z22 = false;
            } else {
                z22 = false;
            }
            if (aVarArr[0] == aVar4) {
                z23 = false;
            } else {
                z23 = false;
            }
            if (z23) {
                i12 = 0;
            }
            eVar2 = this.Q;
            boolean z3116 = !eVar2.h();
            boolean z3117 = zArr[0];
            boolean z3118 = zArr[1];
            i22 = this.f74o;
            int[] iArr12 = this.C;
            if (i22 == 2) {
                z25 = z18;
                z24 = z3116;
            } else {
                z25 = z18;
                z24 = z3116;
            }
            if (z10) {
                fVar3 = fVarK3;
                fVar4 = fVar;
                fVar5 = fVar2;
                i23 = 0;
                i24 = 8;
                c12 = 1;
                z26 = true;
            } else {
                fVar3 = fVarK3;
                fVar4 = fVar;
                fVar5 = fVar2;
                i23 = 0;
                i24 = 8;
                c12 = 1;
                z26 = true;
            }
            if (this.f75p == 2) {
                z27 = false;
            } else {
                z27 = z26;
            }
            if (!z27) {
            }
            if (z21) {
                if (this.A == 1) {
                    float f119 = this.B;
                    y.b bVarL1117 = dVar2.l();
                    bVarL1117.f36937d.j(fVar4, -1.0f);
                    bVarL1117.f36937d.j(fVar3, 1.0f);
                    bVarL1117.f36937d.j(fVarK2, f119);
                    bVarL1117.f36937d.j(fVarK, -f119);
                    dVar2.c(bVarL1117);
                } else {
                    y.f fVar18 = fVar3;
                    float f1110 = this.B;
                    y.b bVarL1118 = dVar2.l();
                    bVarL1118.f36937d.j(fVarK2, -1.0f);
                    bVarL1118.f36937d.j(fVarK, 1.0f);
                    bVarL1118.f36937d.j(fVar4, f1110);
                    bVarL1118.f36937d.j(fVar18, -f1110);
                    dVar2.c(bVarL1118);
                }
            }
            if (eVar2.h()) {
                e eVar18 = eVar2;
                h hVar18 = eVar18.f32f.f30d;
                float radians10 = (float) Math.toRadians(this.D + 90.0f);
                int iE10 = eVar18.e();
                e.a aVar11111 = e.a.f36a;
                y.f fVarK111111112 = dVar2.k(i(aVar11111));
                e.a aVar11112 = e.a.f37b;
                y.f fVarK111111113 = dVar2.k(i(aVar11112));
                e.a aVar11113 = e.a.f38c;
                y.f fVarK111111114 = dVar2.k(i(aVar11113));
                e.a aVar11114 = e.a.f39d;
                y.f fVarK111111115 = dVar2.k(i(aVar11114));
                y.f fVarK111111116 = dVar2.k(hVar18.i(aVar11111));
                y.f fVarK111111117 = dVar2.k(hVar18.i(aVar11112));
                y.f fVarK111111118 = dVar2.k(hVar18.i(aVar11113));
                y.f fVarK111111119 = dVar2.k(hVar18.i(aVar11114));
                y.b bVarL1119 = dVar2.l();
                double d118 = radians10;
                double dSin10 = Math.sin(d118);
                double d119 = iE10;
                bVarL1119.f36937d.j(fVarK111111117, 0.5f);
                bVarL1119.f36937d.j(fVarK111111119, 0.5f);
                bVarL1119.f36937d.j(fVarK111111113, -0.5f);
                bVarL1119.f36937d.j(fVarK111111115, -0.5f);
                bVarL1119.f36935b = -((float) (dSin10 * d119));
                dVar2.c(bVarL1119);
                y.b bVarL11110 = dVar2.l();
                float fCos10 = (float) (Math.cos(d118) * d119);
                bVarL11110.f36937d.j(fVarK111111116, 0.5f);
                bVarL11110.f36937d.j(fVarK111111118, 0.5f);
                bVarL11110.f36937d.j(fVarK111111112, -0.5f);
                bVarL11110.f36937d.j(fVarK111111114, -0.5f);
                bVarL11110.f36935b = -fCos10;
                dVar2.c(bVarL11110);
            }
            this.f66k = false;
            this.f68l = false;
        }
        c10 = 0;
        c11 = 1;
        z11 = false;
        z12 = false;
        i10 = this.f64i0;
        z13 = z11;
        zArr = this.T;
        if (i10 == 8) {
            arrayList = this.S;
            size = arrayList.size();
            z14 = z12;
            i27 = 0;
            while (true) {
                if (i27 < size) {
                    if (!zArr[c10]) {
                        break;
                    } else {
                        return;
                    }
                }
                int i210 = size;
                hashSet2 = arrayList.get(i27).f27a;
                if (hashSet2 != null) {
                    break;
                    break;
                }
                i27++;
                size = i210;
            }
        } else {
            z14 = z12;
        }
        z15 = this.f66k;
        if (z15) {
            if (z15) {
                dVar2.d(fVarK, this.f48a0);
                dVar2.d(fVarK2, this.f48a0 + this.W);
                if (z14) {
                    iVar2 = (i) hVar2;
                    weakReference3 = iVar2.I0;
                    if (weakReference3 != null) {
                        iVar2.I0 = new WeakReference<>(eVar3);
                    } else {
                        iVar2.I0 = new WeakReference<>(eVar3);
                    }
                    weakReference4 = iVar2.K0;
                    if (weakReference4 != null) {
                        iVar2.K0 = new WeakReference<>(eVar4);
                    } else {
                        iVar2.K0 = new WeakReference<>(eVar4);
                    }
                }
            }
            if (this.f68l) {
                dVar2.d(fVarK3, this.f50b0);
                dVar2.d(fVarK4, this.f50b0 + this.X);
                hashSet = eVar7.f27a;
                if (hashSet != null) {
                    dVar2.d(fVarK5, this.f50b0 + this.f52c0);
                }
                if (z13) {
                    iVar = (i) hVar;
                    weakReference = iVar.H0;
                    if (weakReference != null) {
                        iVar.H0 = new WeakReference<>(eVar5);
                    } else {
                        iVar.H0 = new WeakReference<>(eVar5);
                    }
                    weakReference2 = iVar.J0;
                    if (weakReference2 != null) {
                        iVar.J0 = new WeakReference<>(eVar6);
                    } else {
                        iVar.J0 = new WeakReference<>(eVar6);
                    }
                }
            }
            if (this.f66k) {
                this.f66k = false;
                this.f68l = false;
                return;
            }
        } else {
            if (z15) {
                dVar2.d(fVarK, this.f48a0);
                dVar2.d(fVarK2, this.f48a0 + this.W);
                if (z14) {
                    iVar2 = (i) hVar2;
                    weakReference3 = iVar2.I0;
                    if (weakReference3 != null) {
                        iVar2.I0 = new WeakReference<>(eVar3);
                    } else {
                        iVar2.I0 = new WeakReference<>(eVar3);
                    }
                    weakReference4 = iVar2.K0;
                    if (weakReference4 != null) {
                        iVar2.K0 = new WeakReference<>(eVar4);
                    } else {
                        iVar2.K0 = new WeakReference<>(eVar4);
                    }
                }
            }
            if (this.f68l) {
                dVar2.d(fVarK3, this.f50b0);
                dVar2.d(fVarK4, this.f50b0 + this.X);
                hashSet = eVar7.f27a;
                if (hashSet != null) {
                    dVar2.d(fVarK5, this.f50b0 + this.f52c0);
                }
                if (z13) {
                    iVar = (i) hVar;
                    weakReference = iVar.H0;
                    if (weakReference != null) {
                        iVar.H0 = new WeakReference<>(eVar5);
                    } else {
                        iVar.H0 = new WeakReference<>(eVar5);
                    }
                    weakReference2 = iVar.J0;
                    if (weakReference2 != null) {
                        iVar.J0 = new WeakReference<>(eVar6);
                    } else {
                        iVar.J0 = new WeakReference<>(eVar6);
                    }
                }
            }
            if (this.f66k) {
                this.f66k = false;
                this.f68l = false;
                return;
            }
        }
        zArr2 = this.f57f;
        if (z10) {
            eVar = eVar7;
            zArr3 = zArr2;
        } else {
            eVar = eVar7;
            zArr3 = zArr2;
        }
        if (this.V != null) {
            if (w(0)) {
                ((i) this.V).S(this, 0);
                zX = true;
            } else {
                zX = x();
            }
            if (w(1)) {
                ((i) this.V).S(this, 1);
                zY = true;
            } else {
                zY = y();
            }
            if (zX) {
            }
            if (!zY) {
                dVar2.f(dVar2.k(this.V.M), fVarK4, 0, 1);
            }
            z16 = zY;
            z17 = zX;
        } else {
            eVar3 = eVar3;
            z16 = false;
            z17 = false;
        }
        i11 = this.W;
        i12 = this.f54d0;
        if (i11 >= i12) {
            i12 = i11;
        }
        i13 = this.X;
        z18 = z16;
        i14 = this.f56e0;
        if (i13 < i14) {
            i15 = i14;
        } else {
            i15 = i13;
        }
        aVarArr = this.U;
        aVar = aVarArr[0];
        aVar2 = a.f89c;
        if (aVar != aVar2) {
            z19 = true;
        } else {
            z19 = false;
        }
        aVar3 = aVarArr[1];
        if (aVar3 != aVar2) {
            z20 = true;
        } else {
            z20 = false;
        }
        i16 = this.Z;
        this.A = i16;
        f10 = this.Y;
        this.B = f10;
        i17 = this.f79r;
        i18 = this.f80s;
        if (f10 > 0.0f) {
            fVar = fVarK4;
            if (this.f64i0 != 8) {
                if (aVar == aVar2) {
                    i19 = i17;
                } else {
                    i19 = i17;
                }
                if (aVar3 == aVar2) {
                    i26 = i18;
                } else {
                    i26 = i18;
                }
                if (aVar != aVar2) {
                    fVar2 = fVarK5;
                    if (aVar == aVar2) {
                    }
                    if (aVar3 == aVar2) {
                        this.A = 1;
                        if (i16 == -1) {
                            this.B = 1.0f / f10;
                        }
                        i15 = (int) (this.B * i11);
                        if (aVar != aVar2) {
                            i20 = 4;
                        }
                    }
                } else {
                    fVar2 = fVarK5;
                    if (aVar == aVar2) {
                    }
                    if (aVar3 == aVar2) {
                        this.A = 1;
                        if (i16 == -1) {
                            this.B = 1.0f / f10;
                        }
                        i15 = (int) (this.B * i11);
                        if (aVar != aVar2) {
                            i20 = 4;
                        }
                    }
                }
                z14 = z14;
                z21 = true;
                i20 = i26;
                int[] iArr13 = this.f81t;
                iArr13[0] = i19;
                iArr13[1] = i20;
                if (z21) {
                    int i38 = this.A;
                    i21 = -1;
                    if (i38 != 0) {
                    }
                    if (z21) {
                        z22 = false;
                    } else {
                        z22 = false;
                    }
                    if (aVarArr[0] == aVar4) {
                        z23 = false;
                    } else {
                        z23 = false;
                    }
                    if (z23) {
                        i12 = 0;
                    }
                    eVar2 = this.Q;
                    boolean z3119 = !eVar2.h();
                    boolean z31110 = zArr[0];
                    boolean z31111 = zArr[1];
                    i22 = this.f74o;
                    int[] iArr14 = this.C;
                    if (i22 == 2) {
                        z25 = z18;
                        z24 = z3119;
                    } else {
                        z25 = z18;
                        z24 = z3119;
                    }
                    if (z10) {
                        fVar3 = fVarK3;
                        fVar4 = fVar;
                        fVar5 = fVar2;
                        i23 = 0;
                        i24 = 8;
                        c12 = 1;
                        z26 = true;
                    } else {
                        fVar3 = fVarK3;
                        fVar4 = fVar;
                        fVar5 = fVar2;
                        i23 = 0;
                        i24 = 8;
                        c12 = 1;
                        z26 = true;
                    }
                    if (this.f75p == 2) {
                        z27 = false;
                    } else {
                        z27 = z26;
                    }
                    if (!z27) {
                    }
                    if (z21) {
                        if (this.A == 1) {
                            float f1111 = this.B;
                            y.b bVarL11111 = dVar2.l();
                            bVarL11111.f36937d.j(fVar4, -1.0f);
                            bVarL11111.f36937d.j(fVar3, 1.0f);
                            bVarL11111.f36937d.j(fVarK2, f1111);
                            bVarL11111.f36937d.j(fVarK, -f1111);
                            dVar2.c(bVarL11111);
                        } else {
                            y.f fVar19 = fVar3;
                            float f1112 = this.B;
                            y.b bVarL11112 = dVar2.l();
                            bVarL11112.f36937d.j(fVarK2, -1.0f);
                            bVarL11112.f36937d.j(fVarK, 1.0f);
                            bVarL11112.f36937d.j(fVar4, f1112);
                            bVarL11112.f36937d.j(fVar19, -f1112);
                            dVar2.c(bVarL11112);
                        }
                    }
                    if (eVar2.h()) {
                        e eVar19 = eVar2;
                        h hVar19 = eVar19.f32f.f30d;
                        float radians11 = (float) Math.toRadians(this.D + 90.0f);
                        int iE11 = eVar19.e();
                        e.a aVar11115 = e.a.f36a;
                        y.f fVarK1111111110 = dVar2.k(i(aVar11115));
                        e.a aVar11116 = e.a.f37b;
                        y.f fVarK1111111111 = dVar2.k(i(aVar11116));
                        e.a aVar11117 = e.a.f38c;
                        y.f fVarK1111111112 = dVar2.k(i(aVar11117));
                        e.a aVar11118 = e.a.f39d;
                        y.f fVarK1111111113 = dVar2.k(i(aVar11118));
                        y.f fVarK1111111114 = dVar2.k(hVar19.i(aVar11115));
                        y.f fVarK1111111115 = dVar2.k(hVar19.i(aVar11116));
                        y.f fVarK1111111116 = dVar2.k(hVar19.i(aVar11117));
                        y.f fVarK1111111117 = dVar2.k(hVar19.i(aVar11118));
                        y.b bVarL11113 = dVar2.l();
                        double d1110 = radians11;
                        double dSin11 = Math.sin(d1110);
                        double d1111 = iE11;
                        bVarL11113.f36937d.j(fVarK1111111115, 0.5f);
                        bVarL11113.f36937d.j(fVarK1111111117, 0.5f);
                        bVarL11113.f36937d.j(fVarK1111111111, -0.5f);
                        bVarL11113.f36937d.j(fVarK1111111113, -0.5f);
                        bVarL11113.f36935b = -((float) (dSin11 * d1111));
                        dVar2.c(bVarL11113);
                        y.b bVarL11114 = dVar2.l();
                        float fCos11 = (float) (Math.cos(d1110) * d1111);
                        bVarL11114.f36937d.j(fVarK1111111114, 0.5f);
                        bVarL11114.f36937d.j(fVarK1111111116, 0.5f);
                        bVarL11114.f36937d.j(fVarK1111111110, -0.5f);
                        bVarL11114.f36937d.j(fVarK1111111112, -0.5f);
                        bVarL11114.f36935b = -fCos11;
                        dVar2.c(bVarL11114);
                    }
                    this.f66k = false;
                    this.f68l = false;
                }
                i21 = -1;
                if (z21) {
                    z22 = false;
                } else {
                    z22 = false;
                }
                if (aVarArr[0] == aVar4) {
                    z23 = false;
                } else {
                    z23 = false;
                }
                if (z23) {
                    i12 = 0;
                }
                eVar2 = this.Q;
                boolean z31112 = !eVar2.h();
                boolean z31113 = zArr[0];
                boolean z31114 = zArr[1];
                i22 = this.f74o;
                int[] iArr15 = this.C;
                if (i22 == 2) {
                    z25 = z18;
                    z24 = z31112;
                } else {
                    z25 = z18;
                    z24 = z31112;
                }
                if (z10) {
                    fVar3 = fVarK3;
                    fVar4 = fVar;
                    fVar5 = fVar2;
                    i23 = 0;
                    i24 = 8;
                    c12 = 1;
                    z26 = true;
                } else {
                    fVar3 = fVarK3;
                    fVar4 = fVar;
                    fVar5 = fVar2;
                    i23 = 0;
                    i24 = 8;
                    c12 = 1;
                    z26 = true;
                }
                if (this.f75p == 2) {
                    z27 = false;
                } else {
                    z27 = z26;
                }
                if (!z27) {
                }
                if (z21) {
                    if (this.A == 1) {
                        float f1113 = this.B;
                        y.b bVarL11115 = dVar2.l();
                        bVarL11115.f36937d.j(fVar4, -1.0f);
                        bVarL11115.f36937d.j(fVar3, 1.0f);
                        bVarL11115.f36937d.j(fVarK2, f1113);
                        bVarL11115.f36937d.j(fVarK, -f1113);
                        dVar2.c(bVarL11115);
                    } else {
                        y.f fVar110 = fVar3;
                        float f1114 = this.B;
                        y.b bVarL11116 = dVar2.l();
                        bVarL11116.f36937d.j(fVarK2, -1.0f);
                        bVarL11116.f36937d.j(fVarK, 1.0f);
                        bVarL11116.f36937d.j(fVar4, f1114);
                        bVarL11116.f36937d.j(fVar110, -f1114);
                        dVar2.c(bVarL11116);
                    }
                }
                if (eVar2.h()) {
                    e eVar110 = eVar2;
                    h hVar110 = eVar110.f32f.f30d;
                    float radians12 = (float) Math.toRadians(this.D + 90.0f);
                    int iE12 = eVar110.e();
                    e.a aVar11119 = e.a.f36a;
                    y.f fVarK1111111118 = dVar2.k(i(aVar11119));
                    e.a aVar111110 = e.a.f37b;
                    y.f fVarK1111111119 = dVar2.k(i(aVar111110));
                    e.a aVar111111 = e.a.f38c;
                    y.f fVarK11111111110 = dVar2.k(i(aVar111111));
                    e.a aVar111112 = e.a.f39d;
                    y.f fVarK11111111111 = dVar2.k(i(aVar111112));
                    y.f fVarK11111111112 = dVar2.k(hVar110.i(aVar11119));
                    y.f fVarK11111111113 = dVar2.k(hVar110.i(aVar111110));
                    y.f fVarK11111111114 = dVar2.k(hVar110.i(aVar111111));
                    y.f fVarK11111111115 = dVar2.k(hVar110.i(aVar111112));
                    y.b bVarL11117 = dVar2.l();
                    double d1112 = radians12;
                    double dSin12 = Math.sin(d1112);
                    double d1113 = iE12;
                    bVarL11117.f36937d.j(fVarK11111111113, 0.5f);
                    bVarL11117.f36937d.j(fVarK11111111115, 0.5f);
                    bVarL11117.f36937d.j(fVarK1111111119, -0.5f);
                    bVarL11117.f36937d.j(fVarK11111111111, -0.5f);
                    bVarL11117.f36935b = -((float) (dSin12 * d1113));
                    dVar2.c(bVarL11117);
                    y.b bVarL11118 = dVar2.l();
                    float fCos12 = (float) (Math.cos(d1112) * d1113);
                    bVarL11118.f36937d.j(fVarK11111111112, 0.5f);
                    bVarL11118.f36937d.j(fVarK11111111114, 0.5f);
                    bVarL11118.f36937d.j(fVarK1111111118, -0.5f);
                    bVarL11118.f36937d.j(fVarK11111111110, -0.5f);
                    bVarL11118.f36935b = -fCos12;
                    dVar2.c(bVarL11118);
                }
                this.f66k = false;
                this.f68l = false;
            }
            z21 = false;
            int[] iArr16 = this.f81t;
            iArr16[0] = i19;
            iArr16[1] = i20;
            if (z21) {
                int i39 = this.A;
                i21 = -1;
                if (i39 != 0) {
                }
                if (z21) {
                    z22 = false;
                } else {
                    z22 = false;
                }
                if (aVarArr[0] == aVar4) {
                    z23 = false;
                } else {
                    z23 = false;
                }
                if (z23) {
                    i12 = 0;
                }
                eVar2 = this.Q;
                boolean z31115 = !eVar2.h();
                boolean z31116 = zArr[0];
                boolean z31117 = zArr[1];
                i22 = this.f74o;
                int[] iArr17 = this.C;
                if (i22 == 2) {
                    z25 = z18;
                    z24 = z31115;
                } else {
                    z25 = z18;
                    z24 = z31115;
                }
                if (z10) {
                    fVar3 = fVarK3;
                    fVar4 = fVar;
                    fVar5 = fVar2;
                    i23 = 0;
                    i24 = 8;
                    c12 = 1;
                    z26 = true;
                } else {
                    fVar3 = fVarK3;
                    fVar4 = fVar;
                    fVar5 = fVar2;
                    i23 = 0;
                    i24 = 8;
                    c12 = 1;
                    z26 = true;
                }
                if (this.f75p == 2) {
                    z27 = false;
                } else {
                    z27 = z26;
                }
                if (!z27) {
                }
                if (z21) {
                    if (this.A == 1) {
                        float f1115 = this.B;
                        y.b bVarL11119 = dVar2.l();
                        bVarL11119.f36937d.j(fVar4, -1.0f);
                        bVarL11119.f36937d.j(fVar3, 1.0f);
                        bVarL11119.f36937d.j(fVarK2, f1115);
                        bVarL11119.f36937d.j(fVarK, -f1115);
                        dVar2.c(bVarL11119);
                    } else {
                        y.f fVar111 = fVar3;
                        float f1116 = this.B;
                        y.b bVarL111110 = dVar2.l();
                        bVarL111110.f36937d.j(fVarK2, -1.0f);
                        bVarL111110.f36937d.j(fVarK, 1.0f);
                        bVarL111110.f36937d.j(fVar4, f1116);
                        bVarL111110.f36937d.j(fVar111, -f1116);
                        dVar2.c(bVarL111110);
                    }
                }
                if (eVar2.h()) {
                    e eVar111 = eVar2;
                    h hVar111 = eVar111.f32f.f30d;
                    float radians13 = (float) Math.toRadians(this.D + 90.0f);
                    int iE13 = eVar111.e();
                    e.a aVar111113 = e.a.f36a;
                    y.f fVarK11111111116 = dVar2.k(i(aVar111113));
                    e.a aVar111114 = e.a.f37b;
                    y.f fVarK11111111117 = dVar2.k(i(aVar111114));
                    e.a aVar111115 = e.a.f38c;
                    y.f fVarK11111111118 = dVar2.k(i(aVar111115));
                    e.a aVar111116 = e.a.f39d;
                    y.f fVarK11111111119 = dVar2.k(i(aVar111116));
                    y.f fVarK111111111110 = dVar2.k(hVar111.i(aVar111113));
                    y.f fVarK111111111111 = dVar2.k(hVar111.i(aVar111114));
                    y.f fVarK111111111112 = dVar2.k(hVar111.i(aVar111115));
                    y.f fVarK111111111113 = dVar2.k(hVar111.i(aVar111116));
                    y.b bVarL111111 = dVar2.l();
                    double d1114 = radians13;
                    double dSin13 = Math.sin(d1114);
                    double d1115 = iE13;
                    bVarL111111.f36937d.j(fVarK111111111111, 0.5f);
                    bVarL111111.f36937d.j(fVarK111111111113, 0.5f);
                    bVarL111111.f36937d.j(fVarK11111111117, -0.5f);
                    bVarL111111.f36937d.j(fVarK11111111119, -0.5f);
                    bVarL111111.f36935b = -((float) (dSin13 * d1115));
                    dVar2.c(bVarL111111);
                    y.b bVarL111112 = dVar2.l();
                    float fCos13 = (float) (Math.cos(d1114) * d1115);
                    bVarL111112.f36937d.j(fVarK111111111110, 0.5f);
                    bVarL111112.f36937d.j(fVarK111111111112, 0.5f);
                    bVarL111112.f36937d.j(fVarK11111111116, -0.5f);
                    bVarL111112.f36937d.j(fVarK11111111118, -0.5f);
                    bVarL111112.f36935b = -fCos13;
                    dVar2.c(bVarL111112);
                }
                this.f66k = false;
                this.f68l = false;
            }
            i21 = -1;
            if (z21) {
                z22 = false;
            } else {
                z22 = false;
            }
            if (aVarArr[0] == aVar4) {
                z23 = false;
            } else {
                z23 = false;
            }
            if (z23) {
                i12 = 0;
            }
            eVar2 = this.Q;
            boolean z31118 = !eVar2.h();
            boolean z31119 = zArr[0];
            boolean z311110 = zArr[1];
            i22 = this.f74o;
            int[] iArr18 = this.C;
            if (i22 == 2) {
                z25 = z18;
                z24 = z31118;
            } else {
                z25 = z18;
                z24 = z31118;
            }
            if (z10) {
                fVar3 = fVarK3;
                fVar4 = fVar;
                fVar5 = fVar2;
                i23 = 0;
                i24 = 8;
                c12 = 1;
                z26 = true;
            } else {
                fVar3 = fVarK3;
                fVar4 = fVar;
                fVar5 = fVar2;
                i23 = 0;
                i24 = 8;
                c12 = 1;
                z26 = true;
            }
            if (this.f75p == 2) {
                z27 = false;
            } else {
                z27 = z26;
            }
            if (!z27) {
            }
            if (z21) {
                if (this.A == 1) {
                    float f1117 = this.B;
                    y.b bVarL111113 = dVar2.l();
                    bVarL111113.f36937d.j(fVar4, -1.0f);
                    bVarL111113.f36937d.j(fVar3, 1.0f);
                    bVarL111113.f36937d.j(fVarK2, f1117);
                    bVarL111113.f36937d.j(fVarK, -f1117);
                    dVar2.c(bVarL111113);
                } else {
                    y.f fVar112 = fVar3;
                    float f1118 = this.B;
                    y.b bVarL111114 = dVar2.l();
                    bVarL111114.f36937d.j(fVarK2, -1.0f);
                    bVarL111114.f36937d.j(fVarK, 1.0f);
                    bVarL111114.f36937d.j(fVar4, f1118);
                    bVarL111114.f36937d.j(fVar112, -f1118);
                    dVar2.c(bVarL111114);
                }
            }
            if (eVar2.h()) {
                e eVar112 = eVar2;
                h hVar112 = eVar112.f32f.f30d;
                float radians14 = (float) Math.toRadians(this.D + 90.0f);
                int iE14 = eVar112.e();
                e.a aVar111117 = e.a.f36a;
                y.f fVarK111111111114 = dVar2.k(i(aVar111117));
                e.a aVar111118 = e.a.f37b;
                y.f fVarK111111111115 = dVar2.k(i(aVar111118));
                e.a aVar111119 = e.a.f38c;
                y.f fVarK111111111116 = dVar2.k(i(aVar111119));
                e.a aVar1111110 = e.a.f39d;
                y.f fVarK111111111117 = dVar2.k(i(aVar1111110));
                y.f fVarK111111111118 = dVar2.k(hVar112.i(aVar111117));
                y.f fVarK111111111119 = dVar2.k(hVar112.i(aVar111118));
                y.f fVarK1111111111110 = dVar2.k(hVar112.i(aVar111119));
                y.f fVarK1111111111111 = dVar2.k(hVar112.i(aVar1111110));
                y.b bVarL111115 = dVar2.l();
                double d1116 = radians14;
                double dSin14 = Math.sin(d1116);
                double d1117 = iE14;
                bVarL111115.f36937d.j(fVarK111111111119, 0.5f);
                bVarL111115.f36937d.j(fVarK1111111111111, 0.5f);
                bVarL111115.f36937d.j(fVarK111111111115, -0.5f);
                bVarL111115.f36937d.j(fVarK111111111117, -0.5f);
                bVarL111115.f36935b = -((float) (dSin14 * d1117));
                dVar2.c(bVarL111115);
                y.b bVarL111116 = dVar2.l();
                float fCos14 = (float) (Math.cos(d1116) * d1117);
                bVarL111116.f36937d.j(fVarK111111111118, 0.5f);
                bVarL111116.f36937d.j(fVarK1111111111110, 0.5f);
                bVarL111116.f36937d.j(fVarK111111111114, -0.5f);
                bVarL111116.f36937d.j(fVarK111111111116, -0.5f);
                bVarL111116.f36935b = -fCos14;
                dVar2.c(bVarL111116);
            }
            this.f66k = false;
            this.f68l = false;
        }
        fVar = fVarK4;
        fVar2 = fVarK5;
        i19 = i17;
        i20 = i18;
        z21 = false;
        int[] iArr19 = this.f81t;
        iArr19[0] = i19;
        iArr19[1] = i20;
        if (z21) {
            int i310 = this.A;
            i21 = -1;
            if (i310 != 0) {
            }
            if (z21) {
                z22 = false;
            } else {
                z22 = false;
            }
            if (aVarArr[0] == aVar4) {
                z23 = false;
            } else {
                z23 = false;
            }
            if (z23) {
                i12 = 0;
            }
            eVar2 = this.Q;
            boolean z311111 = !eVar2.h();
            boolean z311112 = zArr[0];
            boolean z311113 = zArr[1];
            i22 = this.f74o;
            int[] iArr110 = this.C;
            if (i22 == 2) {
                z25 = z18;
                z24 = z311111;
            } else {
                z25 = z18;
                z24 = z311111;
            }
            if (z10) {
                fVar3 = fVarK3;
                fVar4 = fVar;
                fVar5 = fVar2;
                i23 = 0;
                i24 = 8;
                c12 = 1;
                z26 = true;
            } else {
                fVar3 = fVarK3;
                fVar4 = fVar;
                fVar5 = fVar2;
                i23 = 0;
                i24 = 8;
                c12 = 1;
                z26 = true;
            }
            if (this.f75p == 2) {
                z27 = false;
            } else {
                z27 = z26;
            }
            if (!z27) {
            }
            if (z21) {
                if (this.A == 1) {
                    float f1119 = this.B;
                    y.b bVarL111117 = dVar2.l();
                    bVarL111117.f36937d.j(fVar4, -1.0f);
                    bVarL111117.f36937d.j(fVar3, 1.0f);
                    bVarL111117.f36937d.j(fVarK2, f1119);
                    bVarL111117.f36937d.j(fVarK, -f1119);
                    dVar2.c(bVarL111117);
                } else {
                    y.f fVar113 = fVar3;
                    float f11110 = this.B;
                    y.b bVarL111118 = dVar2.l();
                    bVarL111118.f36937d.j(fVarK2, -1.0f);
                    bVarL111118.f36937d.j(fVarK, 1.0f);
                    bVarL111118.f36937d.j(fVar4, f11110);
                    bVarL111118.f36937d.j(fVar113, -f11110);
                    dVar2.c(bVarL111118);
                }
            }
            if (eVar2.h()) {
                e eVar113 = eVar2;
                h hVar113 = eVar113.f32f.f30d;
                float radians15 = (float) Math.toRadians(this.D + 90.0f);
                int iE15 = eVar113.e();
                e.a aVar1111111 = e.a.f36a;
                y.f fVarK1111111111112 = dVar2.k(i(aVar1111111));
                e.a aVar1111112 = e.a.f37b;
                y.f fVarK1111111111113 = dVar2.k(i(aVar1111112));
                e.a aVar1111113 = e.a.f38c;
                y.f fVarK1111111111114 = dVar2.k(i(aVar1111113));
                e.a aVar1111114 = e.a.f39d;
                y.f fVarK1111111111115 = dVar2.k(i(aVar1111114));
                y.f fVarK1111111111116 = dVar2.k(hVar113.i(aVar1111111));
                y.f fVarK1111111111117 = dVar2.k(hVar113.i(aVar1111112));
                y.f fVarK1111111111118 = dVar2.k(hVar113.i(aVar1111113));
                y.f fVarK1111111111119 = dVar2.k(hVar113.i(aVar1111114));
                y.b bVarL111119 = dVar2.l();
                double d1118 = radians15;
                double dSin15 = Math.sin(d1118);
                double d1119 = iE15;
                bVarL111119.f36937d.j(fVarK1111111111117, 0.5f);
                bVarL111119.f36937d.j(fVarK1111111111119, 0.5f);
                bVarL111119.f36937d.j(fVarK1111111111113, -0.5f);
                bVarL111119.f36937d.j(fVarK1111111111115, -0.5f);
                bVarL111119.f36935b = -((float) (dSin15 * d1119));
                dVar2.c(bVarL111119);
                y.b bVarL1111110 = dVar2.l();
                float fCos15 = (float) (Math.cos(d1118) * d1119);
                bVarL1111110.f36937d.j(fVarK1111111111116, 0.5f);
                bVarL1111110.f36937d.j(fVarK1111111111118, 0.5f);
                bVarL1111110.f36937d.j(fVarK1111111111112, -0.5f);
                bVarL1111110.f36937d.j(fVarK1111111111114, -0.5f);
                bVarL1111110.f36935b = -fCos15;
                dVar2.c(bVarL1111110);
            }
            this.f66k = false;
            this.f68l = false;
        }
        i21 = -1;
        if (z21) {
            z22 = false;
        } else {
            z22 = false;
        }
        if (aVarArr[0] == aVar4) {
            z23 = false;
        } else {
            z23 = false;
        }
        if (z23) {
            i12 = 0;
        }
        eVar2 = this.Q;
        boolean z311114 = !eVar2.h();
        boolean z311115 = zArr[0];
        boolean z311116 = zArr[1];
        i22 = this.f74o;
        int[] iArr111 = this.C;
        if (i22 == 2) {
            z25 = z18;
            z24 = z311114;
        } else {
            z25 = z18;
            z24 = z311114;
        }
        if (z10) {
            fVar3 = fVarK3;
            fVar4 = fVar;
            fVar5 = fVar2;
            i23 = 0;
            i24 = 8;
            c12 = 1;
            z26 = true;
        } else {
            fVar3 = fVarK3;
            fVar4 = fVar;
            fVar5 = fVar2;
            i23 = 0;
            i24 = 8;
            c12 = 1;
            z26 = true;
        }
        if (this.f75p == 2) {
            z27 = false;
        } else {
            z27 = z26;
        }
        if (!z27) {
        }
        if (z21) {
            if (this.A == 1) {
                float f11111 = this.B;
                y.b bVarL1111111 = dVar2.l();
                bVarL1111111.f36937d.j(fVar4, -1.0f);
                bVarL1111111.f36937d.j(fVar3, 1.0f);
                bVarL1111111.f36937d.j(fVarK2, f11111);
                bVarL1111111.f36937d.j(fVarK, -f11111);
                dVar2.c(bVarL1111111);
            } else {
                y.f fVar114 = fVar3;
                float f11112 = this.B;
                y.b bVarL1111112 = dVar2.l();
                bVarL1111112.f36937d.j(fVarK2, -1.0f);
                bVarL1111112.f36937d.j(fVarK, 1.0f);
                bVarL1111112.f36937d.j(fVar4, f11112);
                bVarL1111112.f36937d.j(fVar114, -f11112);
                dVar2.c(bVarL1111112);
            }
        }
        if (eVar2.h()) {
            e eVar114 = eVar2;
            h hVar114 = eVar114.f32f.f30d;
            float radians16 = (float) Math.toRadians(this.D + 90.0f);
            int iE16 = eVar114.e();
            e.a aVar1111115 = e.a.f36a;
            y.f fVarK11111111111110 = dVar2.k(i(aVar1111115));
            e.a aVar1111116 = e.a.f37b;
            y.f fVarK11111111111111 = dVar2.k(i(aVar1111116));
            e.a aVar1111117 = e.a.f38c;
            y.f fVarK11111111111112 = dVar2.k(i(aVar1111117));
            e.a aVar1111118 = e.a.f39d;
            y.f fVarK11111111111113 = dVar2.k(i(aVar1111118));
            y.f fVarK11111111111114 = dVar2.k(hVar114.i(aVar1111115));
            y.f fVarK11111111111115 = dVar2.k(hVar114.i(aVar1111116));
            y.f fVarK11111111111116 = dVar2.k(hVar114.i(aVar1111117));
            y.f fVarK11111111111117 = dVar2.k(hVar114.i(aVar1111118));
            y.b bVarL1111113 = dVar2.l();
            double d11110 = radians16;
            double dSin16 = Math.sin(d11110);
            double d11111 = iE16;
            bVarL1111113.f36937d.j(fVarK11111111111115, 0.5f);
            bVarL1111113.f36937d.j(fVarK11111111111117, 0.5f);
            bVarL1111113.f36937d.j(fVarK11111111111111, -0.5f);
            bVarL1111113.f36937d.j(fVarK11111111111113, -0.5f);
            bVarL1111113.f36935b = -((float) (dSin16 * d11111));
            dVar2.c(bVarL1111113);
            y.b bVarL1111114 = dVar2.l();
            float fCos16 = (float) (Math.cos(d11110) * d11111);
            bVarL1111114.f36937d.j(fVarK11111111111114, 0.5f);
            bVarL1111114.f36937d.j(fVarK11111111111116, 0.5f);
            bVarL1111114.f36937d.j(fVarK11111111111110, -0.5f);
            bVarL1111114.f36937d.j(fVarK11111111111112, -0.5f);
            bVarL1111114.f36935b = -fCos16;
            dVar2.c(bVarL1111114);
        }
        this.f66k = false;
        this.f68l = false;
    }

    public boolean c() {
        return this.f64i0 != 8;
    }

    /* JADX WARN: Code duplicated, block: B:219:0x03a7  */
    /* JADX WARN: Code duplicated, block: B:221:0x03ab  */
    /* JADX WARN: Code duplicated, block: B:228:0x03bf  */
    /* JADX WARN: Code duplicated, block: B:230:0x03e5  */
    /* JADX WARN: Code duplicated, block: B:239:0x0402  */
    /* JADX WARN: Code duplicated, block: B:256:0x0433  */
    /* JADX WARN: Code duplicated, block: B:258:0x0439  */
    /* JADX WARN: Code duplicated, block: B:269:0x044e  */
    /* JADX WARN: Code duplicated, block: B:274:0x0458  */
    /* JADX WARN: Code duplicated, block: B:276:0x045c  */
    /* JADX WARN: Code duplicated, block: B:277:0x045e  */
    /* JADX WARN: Code duplicated, block: B:280:0x0466  */
    /* JADX WARN: Code duplicated, block: B:286:0x0474 A[PHI: r3
      0x0474: PHI (r3v17 int) = (r3v16 int), (r3v21 int), (r3v21 int), (r3v21 int) binds: [B:279:0x0464, B:281:0x046a, B:282:0x046c, B:284:0x0470] A[DONT_GENERATE, DONT_INLINE]] */
    /* JADX WARN: Code duplicated, block: B:289:0x0486 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:290:0x0488  */
    /* JADX WARN: Code duplicated, block: B:291:0x048d  */
    /* JADX WARN: Code duplicated, block: B:293:0x0490  */
    /* JADX WARN: Code duplicated, block: B:302:0x04a7  */
    /* JADX WARN: Code duplicated, block: B:336:0x0503  */
    public final void d(y.d dVar, boolean z10, boolean z11, boolean z12, boolean z13, y.f fVar, y.f fVar2, a aVar, boolean z14, e eVar, e eVar2, int i10, int i11, int i12, int i13, float f10, boolean z15, boolean z16, boolean z17, boolean z18, boolean z19, int i14, int i15, int i16, int i17, float f11, boolean z20) {
        int iMin;
        int i18;
        int i19;
        boolean z21;
        y.f fVarK;
        y.f fVarK2;
        e eVar3;
        y.f fVar3;
        int i20;
        int i21;
        int i22;
        boolean z22;
        boolean z23;
        boolean z24;
        boolean z25;
        h hVar;
        boolean z26;
        int iMin2;
        boolean z27;
        int iE;
        int i23;
        int i24;
        HashSet<e> hashSet;
        boolean z28;
        int i25;
        int i26;
        int i27;
        int i28;
        int i29;
        int i30;
        boolean z29;
        boolean z30;
        int i31;
        dVar = dVar;
        int i32 = i16;
        int i33 = i17;
        y.f fVarK3 = dVar.k(eVar);
        y.f fVarK4 = dVar.k(eVar2);
        y.f fVarK5 = dVar.k(eVar.f32f);
        y.f fVarK6 = dVar.k(eVar2.f32f);
        boolean zH = eVar.h();
        boolean zH2 = eVar2.h();
        boolean zH3 = this.Q.h();
        int i34 = zH2 ? (zH ? 1 : 0) + 1 : zH ? 1 : 0;
        if (zH3) {
            i34++;
        }
        int i35 = i34;
        int i36 = z15 ? 3 : i14;
        int iOrdinal = aVar.ordinal();
        boolean z31 = (iOrdinal == 0 || iOrdinal == 1 || iOrdinal != 2 || i36 == 4) ? false : true;
        int i37 = this.f61h;
        if (i37 != -1 && z10) {
            this.f61h = -1;
            i11 = i37;
            z31 = false;
        }
        int i38 = this.f63i;
        if (i38 == -1 || z10) {
            i38 = i11;
        } else {
            this.f63i = -1;
            z31 = false;
        }
        int i39 = i38;
        if (this.f64i0 == 8) {
            z31 = false;
            iMin = 0;
        } else {
            iMin = i39;
        }
        if (z20) {
            if (!zH && !zH2 && !zH3) {
                dVar.d(fVarK3, i10);
            } else if (zH && !zH2) {
                i18 = 8;
                dVar.e(fVarK3, fVarK5, eVar.e(), 8);
            }
            i18 = 8;
        } else {
            i18 = 8;
        }
        if (z31) {
            if (i35 == 2 || z15 || !(i36 == 1 || i36 == 0)) {
                if (i32 == -2) {
                    i32 = iMin;
                }
                if (i33 == -2) {
                    i33 = iMin;
                }
                if (iMin > 0 && i36 != 1) {
                    iMin = 0;
                }
                if (i32 > 0) {
                    dVar.f(fVarK4, fVarK3, i32, 8);
                    iMin = Math.max(iMin, i32);
                }
                if (i33 > 0) {
                    if (!z11 || i36 != 1) {
                        dVar.g(fVarK4, fVarK3, i33, 8);
                    }
                    iMin = Math.min(iMin, i33);
                }
                if (i36 == 1) {
                    if (z11) {
                        dVar.e(fVarK4, fVarK3, iMin, 8);
                    } else if (z17) {
                        dVar.e(fVarK4, fVarK3, iMin, 5);
                        dVar.g(fVarK4, fVarK3, iMin, 8);
                    } else {
                        dVar.e(fVarK4, fVarK3, iMin, 5);
                        dVar.g(fVarK4, fVarK3, iMin, 8);
                    }
                } else if (i36 == 2) {
                    e.a aVar2 = eVar.f31e;
                    e.a aVar3 = e.a.f39d;
                    e.a aVar4 = e.a.f37b;
                    if (aVar2 == aVar4 || aVar2 == aVar3) {
                        fVarK = dVar.k(this.V.i(aVar4));
                        fVarK2 = dVar.k(this.V.i(aVar3));
                    } else {
                        fVarK = dVar.k(this.V.i(e.a.f36a));
                        fVarK2 = dVar.k(this.V.i(e.a.f38c));
                    }
                    y.b bVarL = dVar.l();
                    int i40 = i32;
                    bVarL.f36937d.j(fVarK4, -1.0f);
                    bVarL.f36937d.j(fVarK3, 1.0f);
                    bVarL.f36937d.j(fVarK2, f11);
                    bVarL.f36937d.j(fVarK, -f11);
                    dVar.c(bVarL);
                    if (z11) {
                        z31 = false;
                    }
                    z21 = z13;
                    i19 = i40;
                } else {
                    i19 = i32;
                    z21 = true;
                }
            } else {
                int iMax = Math.max(i32, iMin);
                if (i33 > 0) {
                    iMax = Math.min(i33, iMax);
                }
                dVar.e(fVarK4, fVarK3, iMax, 8);
                z21 = z13;
                i19 = i32;
                z31 = false;
            }
            if (z20 || z17) {
                boolean z32 = z21;
                if (i35 >= 2 && z11 && z32) {
                    dVar.f(fVarK3, fVar, 0, 8);
                    e eVar4 = this.N;
                    boolean z33 = z10 || eVar4.f32f == null;
                    if (!z10 && (eVar3 = eVar4.f32f) != null) {
                        h hVar2 = eVar3.f30d;
                        if (hVar2.Y != 0.0f) {
                            a[] aVarArr = hVar2.U;
                            a aVar5 = aVarArr[0];
                            a aVar6 = a.f89c;
                            if (aVar5 == aVar6 && aVarArr[1] == aVar6) {
                                z33 = true;
                            } else {
                                z33 = false;
                            }
                        } else {
                            z33 = false;
                        }
                    }
                    if (z33) {
                        dVar.f(fVar2, fVarK4, 0, 8);
                        return;
                    }
                    return;
                }
                return;
            }
            if (zH || zH2 || zH3) {
                if (zH && !zH2) {
                    eVar2 = eVar2;
                    fVarK4 = fVarK4;
                    z21 = z21;
                    fVar3 = fVarK6;
                    z26 = z11;
                    i31 = (z11 && (eVar.f32f.f30d instanceof b)) ? 8 : 5;
                } else if (zH || !zH2) {
                    fVar3 = fVarK6;
                    if (zH && zH2) {
                        h hVar3 = eVar.f32f.f30d;
                        h hVar4 = eVar2.f32f.f30d;
                        z21 = z21;
                        h hVar5 = this.V;
                        int i41 = 6;
                        if (z31) {
                            if (i36 == 0) {
                                if (i33 != 0 || i19 != 0) {
                                    i29 = 5;
                                    i30 = 5;
                                    z29 = true;
                                    z30 = false;
                                    z23 = true;
                                } else if (fVarK5.f36969f && fVar3.f36969f) {
                                    dVar.e(fVarK3, fVarK5, eVar.e(), 8);
                                    dVar.e(fVarK4, fVar3, -eVar2.e(), 8);
                                    return;
                                } else {
                                    i29 = 8;
                                    i30 = 8;
                                    z29 = false;
                                    z30 = true;
                                    z23 = false;
                                }
                                if ((hVar3 instanceof b) || (hVar4 instanceof b)) {
                                    i21 = i29;
                                    fVarK5 = fVarK5;
                                    dVar = dVar;
                                    i36 = i36;
                                    fVarK3 = fVarK3;
                                    fVarK4 = fVarK4;
                                    z24 = z30;
                                    i20 = 6;
                                    fVar2 = fVar2;
                                    z22 = z29;
                                    i22 = 4;
                                } else {
                                    i21 = i29;
                                    fVarK5 = fVarK5;
                                    dVar = dVar;
                                    fVarK3 = fVarK3;
                                    fVarK4 = fVarK4;
                                    z24 = z30;
                                    i20 = 6;
                                    z22 = z29;
                                    i22 = i30;
                                    i36 = i36;
                                    fVar2 = fVar2;
                                }
                            } else {
                                if (i36 == 2) {
                                    if ((hVar3 instanceof b) || (hVar4 instanceof b)) {
                                        i20 = 6;
                                        i21 = 5;
                                    } else {
                                        dVar = dVar;
                                        i36 = i36;
                                        fVarK3 = fVarK3;
                                        fVarK4 = fVarK4;
                                        fVarK5 = fVarK5;
                                        i20 = 6;
                                        i21 = 5;
                                        i22 = 5;
                                    }
                                    z22 = true;
                                    z23 = true;
                                    z24 = false;
                                    fVar2 = fVar2;
                                } else if (i36 == 1) {
                                    i20 = 6;
                                    i21 = 8;
                                } else if (i36 == 3) {
                                    i36 = i36;
                                    if (this.A == -1) {
                                        if (z18) {
                                            dVar = dVar;
                                            fVar2 = fVar2;
                                            fVarK3 = fVarK3;
                                            fVarK4 = fVarK4;
                                            fVarK5 = fVarK5;
                                            i20 = z11 ? 5 : 4;
                                        } else {
                                            dVar = dVar;
                                            fVar2 = fVar2;
                                            fVarK3 = fVarK3;
                                            fVarK4 = fVarK4;
                                            fVarK5 = fVarK5;
                                            i20 = 8;
                                        }
                                        i21 = 8;
                                    } else {
                                        if (z15) {
                                            if (i15 == 2 || i15 == 1) {
                                                i27 = 5;
                                                i28 = 4;
                                            } else {
                                                i27 = 8;
                                                i28 = 5;
                                            }
                                            i22 = i28;
                                            i20 = 6;
                                            z22 = true;
                                            z23 = true;
                                            z24 = true;
                                        } else {
                                            if (i33 > 0) {
                                                dVar = dVar;
                                                fVar2 = fVar2;
                                                fVarK3 = fVarK3;
                                                fVarK4 = fVarK4;
                                                fVarK5 = fVarK5;
                                                i20 = 6;
                                                i21 = 5;
                                            } else if (i33 != 0 || i19 != 0) {
                                                dVar = dVar;
                                                fVar2 = fVar2;
                                                fVarK3 = fVarK3;
                                                fVarK4 = fVarK4;
                                                fVarK5 = fVarK5;
                                                i20 = 6;
                                                i21 = 5;
                                                i22 = 4;
                                            } else if (z18) {
                                                i27 = (hVar3 == hVar5 || hVar4 == hVar5) ? 5 : 4;
                                                i20 = 6;
                                                i22 = 4;
                                                z22 = true;
                                                z23 = true;
                                                z24 = true;
                                            } else {
                                                dVar = dVar;
                                                fVar2 = fVar2;
                                                fVarK3 = fVarK3;
                                                fVarK4 = fVarK4;
                                                fVarK5 = fVarK5;
                                                i20 = 6;
                                                i21 = 5;
                                                i22 = 8;
                                            }
                                            z22 = true;
                                            z23 = true;
                                            z24 = true;
                                        }
                                        i21 = i27;
                                        dVar = dVar;
                                    }
                                    i22 = 5;
                                    z22 = true;
                                    z23 = true;
                                    z24 = true;
                                } else {
                                    i20 = 6;
                                    i21 = 5;
                                    i22 = 4;
                                    z22 = false;
                                    z23 = false;
                                }
                                i22 = 4;
                                z22 = true;
                                z23 = true;
                                z24 = false;
                                fVar2 = fVar2;
                            }
                            if (z23 || fVarK5 != fVar3 || hVar3 == hVar5) {
                                z25 = true;
                            } else {
                                z23 = false;
                                z25 = false;
                            }
                            if (z22) {
                                if (z31 && !z16 && !z18 && fVarK5 == fVar && fVar3 == fVar2) {
                                    i26 = 8;
                                    z26 = false;
                                    i25 = 8;
                                    z28 = false;
                                } else {
                                    z26 = z11;
                                    z28 = z25;
                                    i25 = i21;
                                    i26 = i20;
                                }
                                y.f fVar4 = fVarK5;
                                hVar = hVar4;
                                dVar.b(fVarK3, fVar4, eVar.e(), f10, fVar3, fVarK4, eVar2.e(), i26);
                                fVarK5 = fVar4;
                                i21 = i25;
                                z25 = z28;
                            } else {
                                hVar = hVar4;
                                z26 = z11;
                            }
                            if (this.f64i0 != 8 && ((hashSet = eVar2.f27a) == null || hashSet.size() <= 0)) {
                                return;
                            }
                            if (z23) {
                                if (z26 && fVarK5 != fVar3 && !z31 && ((hVar3 instanceof b) || (hVar instanceof b))) {
                                    i21 = 6;
                                }
                                dVar.f(fVarK3, fVarK5, eVar.e(), i21);
                                dVar.g(fVarK4, fVar3, -eVar2.e(), i21);
                            }
                            if (z26 || !z19 || (hVar3 instanceof b) || (hVar instanceof b) || hVar == hVar5) {
                                iMin2 = i22;
                                z27 = z25;
                            } else {
                                iMin2 = 6;
                                i21 = 6;
                                z27 = true;
                            }
                            if (z27) {
                                if (z24 && (!z18 || z12)) {
                                    if (hVar3 != hVar5 && hVar != hVar5) {
                                        i41 = iMin2;
                                    }
                                    if ((hVar3 instanceof k) || (hVar instanceof k)) {
                                        i41 = 5;
                                    }
                                    if ((hVar3 instanceof b) || (hVar instanceof b)) {
                                        i41 = 5;
                                    }
                                    if (z18) {
                                        i24 = 5;
                                    } else {
                                        i24 = i41;
                                    }
                                    iMin2 = Math.max(i24, iMin2);
                                }
                                if (z26) {
                                    iMin2 = Math.min(i21, iMin2);
                                    if (z15 || z18 || !(hVar3 == hVar5 || hVar == hVar5)) {
                                        i23 = iMin2;
                                    } else {
                                        i23 = 4;
                                    }
                                } else {
                                    i23 = iMin2;
                                }
                                dVar.e(fVarK3, fVarK5, eVar.e(), i23);
                                dVar.e(fVarK4, fVar3, -eVar2.e(), i23);
                            }
                            if (z26) {
                                if (fVar == fVarK5) {
                                    iE = eVar.e();
                                } else {
                                    iE = 0;
                                }
                                if (fVarK5 != fVar) {
                                    dVar.f(fVarK3, fVar, iE, 5);
                                }
                            }
                            if (!z26 && z31 && i12 == 0 && i19 == 0) {
                                if (z31 && i36 == 3) {
                                    dVar.f(fVarK4, fVarK3, 0, 8);
                                } else {
                                    dVar.f(fVarK4, fVarK3, 0, 5);
                                }
                            }
                        } else {
                            if (fVarK5.f36969f && fVar3.f36969f) {
                                dVar.b(fVarK3, fVarK5, eVar.e(), f10, fVar3, fVarK4, eVar2.e(), 8);
                                if (z11 && z21) {
                                    int iE2 = eVar2.f32f != null ? eVar2.e() : 0;
                                    if (fVar3 != fVar2) {
                                        dVar.f(fVar2, fVarK4, iE2, 5);
                                        return;
                                    }
                                    return;
                                }
                                return;
                            }
                            i20 = 6;
                            i21 = 5;
                            i22 = 4;
                            z22 = true;
                            z23 = true;
                        }
                        z24 = false;
                        if (z23) {
                            z25 = true;
                        } else {
                            z25 = true;
                        }
                        if (z22) {
                            if (z31) {
                                z26 = z11;
                                z28 = z25;
                                i25 = i21;
                                i26 = i20;
                            } else {
                                z26 = z11;
                                z28 = z25;
                                i25 = i21;
                                i26 = i20;
                            }
                            y.f fVar5 = fVarK5;
                            hVar = hVar4;
                            dVar.b(fVarK3, fVar5, eVar.e(), f10, fVar3, fVarK4, eVar2.e(), i26);
                            fVarK5 = fVar5;
                            i21 = i25;
                            z25 = z28;
                        } else {
                            hVar = hVar4;
                            z26 = z11;
                        }
                        if (this.f64i0 != 8) {
                        }
                        if (z23) {
                            if (z26) {
                                i21 = 6;
                            }
                            dVar.f(fVarK3, fVarK5, eVar.e(), i21);
                            dVar.g(fVarK4, fVar3, -eVar2.e(), i21);
                        }
                        if (z26) {
                            iMin2 = i22;
                            z27 = z25;
                        } else {
                            iMin2 = i22;
                            z27 = z25;
                        }
                        if (z27) {
                            if (z24) {
                                if (hVar3 != hVar5) {
                                    i41 = iMin2;
                                }
                                if (hVar3 instanceof k) {
                                    i41 = 5;
                                } else {
                                    i41 = 5;
                                }
                                if (hVar3 instanceof b) {
                                    i41 = 5;
                                } else {
                                    i41 = 5;
                                }
                                if (z18) {
                                    i24 = 5;
                                } else {
                                    i24 = i41;
                                }
                                iMin2 = Math.max(i24, iMin2);
                            }
                            if (z26) {
                                iMin2 = Math.min(i21, iMin2);
                                if (z15) {
                                    i23 = iMin2;
                                } else {
                                    i23 = iMin2;
                                }
                            } else {
                                i23 = iMin2;
                            }
                            dVar.e(fVarK3, fVarK5, eVar.e(), i23);
                            dVar.e(fVarK4, fVar3, -eVar2.e(), i23);
                        }
                        if (z26) {
                            if (fVar == fVarK5) {
                                iE = eVar.e();
                            } else {
                                iE = 0;
                            }
                            if (fVarK5 != fVar) {
                                dVar.f(fVarK3, fVar, iE, 5);
                            }
                        }
                        if (!z26) {
                        }
                    }
                    i31 = 5;
                } else {
                    fVar3 = fVarK6;
                    dVar.e(fVarK4, fVar3, -eVar2.e(), 8);
                    if (z11) {
                        dVar.f(fVarK3, fVar, 0, 5);
                    }
                }
                if (z26 || !z21) {
                    return;
                }
                int iE3 = eVar2.f32f != null ? eVar2.e() : 0;
                if (fVar3 != fVar2) {
                    dVar.f(fVar2, fVarK4, iE3, i31);
                    return;
                }
                return;
            }
            fVar3 = fVarK6;
            z26 = z11;
            i31 = 5;
            if (z26) {
                return;
            } else {
                return;
            }
        }
        if (z14) {
            dVar.e(fVarK4, fVarK3, 0, 3);
            if (i12 > 0) {
                dVar.f(fVarK4, fVarK3, i12, i18);
            }
            if (i13 < Integer.MAX_VALUE) {
                dVar.g(fVarK4, fVarK3, i13, i18);
            }
        } else {
            dVar.e(fVarK4, fVarK3, iMin, i18);
        }
        z21 = z13;
        i19 = i32;
        if (z20) {
        }
        boolean z34 = z21;
        if (i35 >= 2) {
        }
    }

    public final void e(e.a aVar, h hVar, e.a aVar2, int i10) {
        boolean z10;
        e.a aVar3 = e.a.f43h;
        e.a aVar4 = e.a.f42g;
        e.a aVar5 = e.a.f36a;
        e.a aVar6 = e.a.f37b;
        e.a aVar7 = e.a.f38c;
        e.a aVar8 = e.a.f39d;
        e.a aVar9 = e.a.f41f;
        if (aVar == aVar9) {
            if (aVar2 != aVar9) {
                if (aVar2 == aVar5 || aVar2 == aVar7) {
                    e(aVar5, hVar, aVar2, 0);
                    e(aVar7, hVar, aVar2, 0);
                    i(aVar9).a(hVar.i(aVar2), 0);
                    return;
                } else {
                    if (aVar2 == aVar6 || aVar2 == aVar8) {
                        e(aVar6, hVar, aVar2, 0);
                        e(aVar8, hVar, aVar2, 0);
                        i(aVar9).a(hVar.i(aVar2), 0);
                        return;
                    }
                    return;
                }
            }
            e eVarI = i(aVar5);
            e eVarI2 = i(aVar7);
            e eVarI3 = i(aVar6);
            e eVarI4 = i(aVar8);
            boolean z11 = true;
            if ((eVarI == null || !eVarI.h()) && (eVarI2 == null || !eVarI2.h())) {
                e(aVar5, hVar, aVar5, 0);
                e(aVar7, hVar, aVar7, 0);
                z10 = true;
            } else {
                z10 = false;
            }
            if ((eVarI3 == null || !eVarI3.h()) && (eVarI4 == null || !eVarI4.h())) {
                e(aVar6, hVar, aVar6, 0);
                e(aVar8, hVar, aVar8, 0);
            } else {
                z11 = false;
            }
            if (z10 && z11) {
                i(aVar9).a(hVar.i(aVar9), 0);
                return;
            } else if (z10) {
                i(aVar4).a(hVar.i(aVar4), 0);
                return;
            } else {
                if (z11) {
                    i(aVar3).a(hVar.i(aVar3), 0);
                    return;
                }
                return;
            }
        }
        if (aVar == aVar4 && (aVar2 == aVar5 || aVar2 == aVar7)) {
            e eVarI5 = i(aVar5);
            e eVarI6 = hVar.i(aVar2);
            e eVarI7 = i(aVar7);
            eVarI5.a(eVarI6, 0);
            eVarI7.a(eVarI6, 0);
            i(aVar4).a(eVarI6, 0);
            return;
        }
        if (aVar == aVar3 && (aVar2 == aVar6 || aVar2 == aVar8)) {
            e eVarI8 = hVar.i(aVar2);
            i(aVar6).a(eVarI8, 0);
            i(aVar8).a(eVarI8, 0);
            i(aVar3).a(eVarI8, 0);
            return;
        }
        if (aVar == aVar4 && aVar2 == aVar4) {
            i(aVar5).a(hVar.i(aVar5), 0);
            i(aVar7).a(hVar.i(aVar7), 0);
            i(aVar4).a(hVar.i(aVar2), 0);
            return;
        }
        if (aVar == aVar3 && aVar2 == aVar3) {
            i(aVar6).a(hVar.i(aVar6), 0);
            i(aVar8).a(hVar.i(aVar8), 0);
            i(aVar3).a(hVar.i(aVar2), 0);
            return;
        }
        e eVarI9 = i(aVar);
        e eVarI10 = hVar.i(aVar2);
        if (eVarI9.i(eVarI10)) {
            e.a aVar10 = e.a.f40e;
            if (aVar == aVar10) {
                e eVarI11 = i(aVar6);
                e eVarI12 = i(aVar8);
                if (eVarI11 != null) {
                    eVarI11.j();
                }
                if (eVarI12 != null) {
                    eVarI12.j();
                }
            } else if (aVar == aVar6 || aVar == aVar8) {
                e eVarI13 = i(aVar10);
                if (eVarI13 != null) {
                    eVarI13.j();
                }
                e eVarI14 = i(aVar9);
                if (eVarI14.f32f != eVarI10) {
                    eVarI14.j();
                }
                e eVarF = i(aVar).f();
                e eVarI15 = i(aVar3);
                if (eVarI15.h()) {
                    eVarF.j();
                    eVarI15.j();
                }
            } else if (aVar == aVar5 || aVar == aVar7) {
                e eVarI16 = i(aVar9);
                if (eVarI16.f32f != eVarI10) {
                    eVarI16.j();
                }
                e eVarF2 = i(aVar).f();
                e eVarI17 = i(aVar4);
                if (eVarI17.h()) {
                    eVarF2.j();
                    eVarI17.j();
                }
            }
            eVarI9.a(eVarI10, i10);
        }
    }

    public final void f(e eVar, e eVar2, int i10) {
        if (eVar.f30d == this) {
            e(eVar.f31e, eVar2.f30d, eVar2.f31e, i10);
        }
    }

    public final void g(y.d dVar) {
        dVar.k(this.J);
        dVar.k(this.K);
        dVar.k(this.L);
        dVar.k(this.M);
        if (this.f52c0 > 0) {
            dVar.k(this.N);
        }
    }

    public final void h() {
        if (this.f53d == null) {
            b0.l lVar = new b0.l(this);
            lVar.f4397h.f4361e = b0.f.a.f4371d;
            lVar.f4398i.f4361e = b0.f.a.f4372e;
            lVar.f4395f = 0;
            this.f53d = lVar;
        }
        if (this.f55e == null) {
            b0.n nVar = new b0.n(this);
            b0.f fVar = new b0.f(nVar);
            nVar.f4382k = fVar;
            nVar.f4383l = null;
            nVar.f4397h.f4361e = b0.f.a.f4373f;
            nVar.f4398i.f4361e = b0.f.a.f4374g;
            fVar.f4361e = b0.f.a.f4375h;
            nVar.f4395f = 1;
            this.f55e = nVar;
        }
    }

    public e i(e.a aVar) {
        switch (aVar.ordinal()) {
            case 0:
                return null;
            case 1:
                return this.J;
            case 2:
                return this.K;
            case 3:
                return this.L;
            case 4:
                return this.M;
            case 5:
                return this.N;
            case 6:
                return this.Q;
            case 7:
                return this.O;
            case 8:
                return this.P;
            default:
                throw new AssertionError(aVar.name());
        }
    }

    public final a j(int i10) {
        a[] aVarArr = this.U;
        if (i10 == 0) {
            return aVarArr[0];
        }
        if (i10 == 1) {
            return aVarArr[1];
        }
        return null;
    }

    public final int k() {
        if (this.f64i0 == 8) {
            return 0;
        }
        return this.X;
    }

    public final h l(int i10) {
        e eVar;
        e eVar2;
        if (i10 != 0) {
            if (i10 == 1 && (eVar2 = (eVar = this.M).f32f) != null && eVar2.f32f == eVar) {
                return eVar2.f30d;
            }
            return null;
        }
        e eVar3 = this.L;
        e eVar4 = eVar3.f32f;
        if (eVar4 == null || eVar4.f32f != eVar3) {
            return null;
        }
        return eVar4.f30d;
    }

    public final h m(int i10) {
        e eVar;
        e eVar2;
        if (i10 != 0) {
            if (i10 == 1 && (eVar2 = (eVar = this.K).f32f) != null && eVar2.f32f == eVar) {
                return eVar2.f30d;
            }
            return null;
        }
        e eVar3 = this.J;
        e eVar4 = eVar3.f32f;
        if (eVar4 == null || eVar4.f32f != eVar3) {
            return null;
        }
        return eVar4.f30d;
    }

    public void n(StringBuilder sb2) {
        sb2.append("  " + this.j + ":{\n");
        StringBuilder sb3 = new StringBuilder("    actualWidth:");
        sb3.append(this.W);
        sb2.append(sb3.toString());
        sb2.append("\n");
        sb2.append("    actualHeight:" + this.X);
        sb2.append("\n");
        sb2.append("    actualLeft:" + this.f48a0);
        sb2.append("\n");
        sb2.append("    actualTop:" + this.f50b0);
        sb2.append("\n");
        p(sb2, "left", this.J);
        p(sb2, Constant.MAP_KEY_TOP, this.K);
        p(sb2, "right", this.L);
        p(sb2, "bottom", this.M);
        p(sb2, "baseline", this.N);
        p(sb2, "centerX", this.O);
        p(sb2, "centerY", this.P);
        int i10 = this.W;
        int i11 = this.f54d0;
        int[] iArr = this.C;
        int i12 = iArr[0];
        int i13 = this.u;
        int i14 = this.f79r;
        float f10 = this.f83w;
        a[] aVarArr = this.U;
        a aVar = aVarArr[0];
        float[] fArr = this.f71m0;
        float f11 = fArr[0];
        o(sb2, "    width", i10, i11, i12, i13, i14, f10, aVar);
        int i15 = this.X;
        int i16 = this.f56e0;
        int i17 = iArr[1];
        int i18 = this.f84x;
        int i19 = this.f80s;
        float f12 = this.f86z;
        a aVar2 = aVarArr[1];
        float f13 = fArr[1];
        o(sb2, "    height", i15, i16, i17, i18, i19, f12, aVar2);
        float f14 = this.Y;
        int i20 = this.Z;
        if (f14 != 0.0f) {
            sb2.append("    dimensionRatio");
            sb2.append(" :  [");
            sb2.append(f14);
            sb2.append(",");
            sb2.append(i20);
            sb2.append("");
            sb2.append("],\n");
        }
        H(sb2, "    horizontalBias", this.f58f0, 0.5f);
        H(sb2, "    verticalBias", this.f60g0, 0.5f);
        G(this.f67k0, 0, "    horizontalChainStyle", sb2);
        G(this.f69l0, 0, "    verticalChainStyle", sb2);
        sb2.append("  }");
    }

    public final int q() {
        if (this.f64i0 == 8) {
            return 0;
        }
        return this.W;
    }

    public final int r() {
        h hVar = this.V;
        return (hVar == null || !(hVar instanceof i)) ? this.f48a0 : ((i) hVar).f98y0 + this.f48a0;
    }

    public final int s() {
        h hVar = this.V;
        return (hVar == null || !(hVar instanceof i)) ? this.f50b0 : ((i) hVar).f99z0 + this.f50b0;
    }

    /* JADX WARN: Code duplicated, block: B:29:0x003a A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:30:0x003b A[RETURN] */
    public final boolean t(int i10) {
        if (i10 == 0) {
            if ((this.J.f32f != null ? 1 : 0) + (this.L.f32f != null ? 1 : 0) < 2) {
                return true;
            }
            return false;
        }
        if ((this.K.f32f != null ? 1 : 0) + (this.M.f32f != null ? 1 : 0) + (this.N.f32f != null ? 1 : 0) < 2) {
            return true;
        }
        return false;
    }

    public String toString() {
        StringBuilder sbD = q.d("");
        sbD.append(this.f65j0 != null ? a0.a.c(new StringBuilder("id: "), this.f65j0, " ") : "");
        sbD.append("(");
        sbD.append(this.f48a0);
        sbD.append(", ");
        sbD.append(this.f50b0);
        sbD.append(") - (");
        sbD.append(this.W);
        sbD.append(" x ");
        return g.c(sbD, this.X, ")");
    }

    public final boolean u(int i10, int i11) {
        e eVar;
        e eVar2;
        e eVar3;
        e eVar4;
        if (i10 == 0) {
            e eVar5 = this.J;
            e eVar6 = eVar5.f32f;
            if (eVar6 == null || !eVar6.f29c || (eVar4 = (eVar3 = this.L).f32f) == null || !eVar4.f29c) {
                return false;
            }
            return (eVar4.d() - eVar3.e()) - (eVar5.e() + eVar5.f32f.d()) >= i11;
        }
        e eVar7 = this.K;
        e eVar8 = eVar7.f32f;
        if (eVar8 == null || !eVar8.f29c || (eVar2 = (eVar = this.M).f32f) == null || !eVar2.f29c) {
            return false;
        }
        return (eVar2.d() - eVar.e()) - (eVar7.e() + eVar7.f32f.d()) >= i11;
    }

    public final void v(e.a aVar, h hVar, e.a aVar2, int i10, int i11) {
        i(aVar).b(hVar.i(aVar2), i10, i11, true);
    }

    public final boolean w(int i10) {
        e eVar;
        e eVar2;
        int i11 = i10 * 2;
        e[] eVarArr = this.R;
        e eVar3 = eVarArr[i11];
        e eVar4 = eVar3.f32f;
        return (eVar4 == null || eVar4.f32f == eVar3 || (eVar2 = (eVar = eVarArr[i11 + 1]).f32f) == null || eVar2.f32f != eVar) ? false : true;
    }

    public final boolean x() {
        e eVar = this.J;
        e eVar2 = eVar.f32f;
        if (eVar2 != null && eVar2.f32f == eVar) {
            return true;
        }
        e eVar3 = this.L;
        e eVar4 = eVar3.f32f;
        return eVar4 != null && eVar4.f32f == eVar3;
    }

    public final boolean y() {
        e eVar = this.K;
        e eVar2 = eVar.f32f;
        if (eVar2 != null && eVar2.f32f == eVar) {
            return true;
        }
        e eVar3 = this.M;
        e eVar4 = eVar3.f32f;
        return eVar4 != null && eVar4.f32f == eVar3;
    }

    public final boolean z() {
        return this.f59g && this.f64i0 != 8;
    }
}
