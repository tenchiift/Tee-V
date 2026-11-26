package v5;

import android.util.SparseArray;
import com.google.android.exoplayer2.Format;
import com.unity3d.services.core.device.MimeTypes;
import d7.j0;
import java.util.ArrayList;
import java.util.Arrays;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: loaded from: classes.dex */
public final class m implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final z f35185a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f35186b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f35187c;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f35191g;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public String f35193i;
    public l5.w j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public a f35194k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public boolean f35195l;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f35197n;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean[] f35192h = new boolean[3];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final r f35188d = new r(7);

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final r f35189e = new r(8);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final r f35190f = new r(6);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f35196m = -9223372036854775807L;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final d7.x f35198o = new d7.x();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final l5.w f35199a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f35200b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f35201c;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final b5.l f35204f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public byte[] f35205g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f35206h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f35207i;
        public long j;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public long f35209l;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public long f35213p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public long f35214q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public boolean f35215r;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final SparseArray<d7.t.b> f35202d = new SparseArray<>();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final SparseArray<d7.t.a> f35203e = new SparseArray<>();

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public C0377a f35210m = new C0377a();

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public C0377a f35211n = new C0377a();

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f35208k = false;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public boolean f35212o = false;

        /* JADX INFO: renamed from: v5.m$a$a, reason: collision with other inner class name */
        public static final class C0377a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public boolean f35216a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public boolean f35217b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public d7.t.b f35218c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public int f35219d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public int f35220e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public int f35221f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public int f35222g;

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public boolean f35223h;

            /* JADX INFO: renamed from: i, reason: collision with root package name */
            public boolean f35224i;
            public boolean j;

            /* JADX INFO: renamed from: k, reason: collision with root package name */
            public boolean f35225k;

            /* JADX INFO: renamed from: l, reason: collision with root package name */
            public int f35226l;

            /* JADX INFO: renamed from: m, reason: collision with root package name */
            public int f35227m;

            /* JADX INFO: renamed from: n, reason: collision with root package name */
            public int f35228n;

            /* JADX INFO: renamed from: o, reason: collision with root package name */
            public int f35229o;

            /* JADX INFO: renamed from: p, reason: collision with root package name */
            public int f35230p;
        }

        public a(l5.w wVar, boolean z10, boolean z11) {
            this.f35199a = wVar;
            this.f35200b = z10;
            this.f35201c = z11;
            byte[] bArr = new byte[128];
            this.f35205g = bArr;
            this.f35204f = new b5.l(bArr, 0, 0);
            C0377a c0377a = this.f35211n;
            c0377a.f35217b = false;
            c0377a.f35216a = false;
        }
    }

    public m(z zVar, boolean z10, boolean z11) {
        this.f35185a = zVar;
        this.f35186b = z10;
        this.f35187c = z11;
    }

    /* JADX WARN: Code duplicated, block: B:108:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:109:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:57:0x0102  */
    /* JADX WARN: Code duplicated, block: B:58:0x0104  */
    /* JADX WARN: Code duplicated, block: B:60:0x0107  */
    /* JADX WARN: Code duplicated, block: B:63:0x010e  */
    /* JADX WARN: Code duplicated, block: B:64:0x0113  */
    /* JADX WARN: Code duplicated, block: B:67:0x0118  */
    /* JADX WARN: Code duplicated, block: B:70:0x011f  */
    /* JADX WARN: Code duplicated, block: B:79:0x0135  */
    /* JADX WARN: Code duplicated, block: B:80:0x0137  */
    @RequiresNonNull({"sampleReader"})
    public final void a(int i10, byte[] bArr, int i11) {
        boolean zE;
        boolean zE2;
        boolean z10;
        boolean z11;
        int iG;
        int i12;
        int iH;
        int iH2;
        int iF;
        int iH3;
        if (!this.f35195l || this.f35194k.f35201c) {
            this.f35188d.a(i10, bArr, i11);
            this.f35189e.a(i10, bArr, i11);
        }
        this.f35190f.a(i10, bArr, i11);
        a aVar = this.f35194k;
        SparseArray<d7.t.a> sparseArray = aVar.f35203e;
        b5.l lVar = aVar.f35204f;
        if (aVar.f35208k) {
            int i13 = i11 - i10;
            byte[] bArr2 = aVar.f35205g;
            int length = bArr2.length;
            int i14 = aVar.f35206h + i13;
            if (length < i14) {
                aVar.f35205g = Arrays.copyOf(bArr2, i14 * 2);
            }
            System.arraycopy(bArr, i10, aVar.f35205g, aVar.f35206h, i13);
            int i15 = aVar.f35206h + i13;
            aVar.f35206h = i15;
            lVar.f4519b = aVar.f35205g;
            lVar.f4521d = 0;
            lVar.f4520c = i15;
            lVar.f4522e = 0;
            lVar.a();
            if (lVar.c(8)) {
                lVar.k();
                int iF2 = lVar.f(2);
                lVar.l(5);
                if (lVar.d()) {
                    lVar.g();
                    if (lVar.d()) {
                        int iG2 = lVar.g();
                        if (!aVar.f35201c) {
                            aVar.f35208k = false;
                            a.C0377a c0377a = aVar.f35211n;
                            c0377a.f35220e = iG2;
                            c0377a.f35217b = true;
                            return;
                        }
                        if (lVar.d()) {
                            int iG3 = lVar.g();
                            if (sparseArray.indexOfKey(iG3) < 0) {
                                aVar.f35208k = false;
                                return;
                            }
                            d7.t.a aVar2 = sparseArray.get(iG3);
                            SparseArray<d7.t.b> sparseArray2 = aVar.f35202d;
                            int i16 = aVar2.f21556a;
                            boolean z12 = aVar2.f21557b;
                            d7.t.b bVar = sparseArray2.get(i16);
                            boolean z13 = bVar.f21565h;
                            int i17 = bVar.f21568l;
                            int i18 = bVar.j;
                            if (z13) {
                                if (!lVar.c(2)) {
                                    return;
                                } else {
                                    lVar.l(2);
                                }
                            }
                            if (lVar.c(i18)) {
                                int iF3 = lVar.f(i18);
                                if (!bVar.f21566i) {
                                    if (lVar.c(1)) {
                                        zE = lVar.e();
                                        if (zE) {
                                            if (!lVar.c(1)) {
                                                return;
                                            }
                                            zE2 = lVar.e();
                                            z10 = true;
                                        }
                                        if (aVar.f35207i == 5) {
                                            z11 = true;
                                        } else {
                                            z11 = false;
                                        }
                                        if (z11) {
                                            iG = 0;
                                        } else if (!lVar.d()) {
                                            return;
                                        } else {
                                            iG = lVar.g();
                                        }
                                        i12 = bVar.f21567k;
                                        if (i12 == 0) {
                                            if (i12 == 1 || bVar.f21569m) {
                                                iH = 0;
                                                iH2 = 0;
                                                iF = 0;
                                            } else {
                                                if (!lVar.d()) {
                                                    return;
                                                }
                                                iH3 = lVar.h();
                                                if (!z12 || zE) {
                                                    iH = 0;
                                                    iH2 = 0;
                                                } else {
                                                    if (!lVar.d()) {
                                                        return;
                                                    }
                                                    iH2 = lVar.h();
                                                    iH = 0;
                                                }
                                                iF = 0;
                                            }
                                            a.C0377a c0377a2 = aVar.f35211n;
                                            c0377a2.f35218c = bVar;
                                            c0377a2.f35219d = iF2;
                                            c0377a2.f35220e = iG2;
                                            c0377a2.f35221f = iF3;
                                            c0377a2.f35222g = iG3;
                                            c0377a2.f35223h = zE;
                                            c0377a2.f35224i = z10;
                                            c0377a2.j = zE2;
                                            c0377a2.f35225k = z11;
                                            c0377a2.f35226l = iG;
                                            c0377a2.f35227m = iF;
                                            c0377a2.f35228n = iH;
                                            c0377a2.f35229o = iH3;
                                            c0377a2.f35230p = iH2;
                                            c0377a2.f35216a = true;
                                            c0377a2.f35217b = true;
                                            aVar.f35208k = false;
                                        }
                                        if (!lVar.c(i17)) {
                                            return;
                                        }
                                        iF = lVar.f(i17);
                                        if (z12 || zE) {
                                            iH = 0;
                                        } else if (!lVar.d()) {
                                            return;
                                        } else {
                                            iH = lVar.h();
                                        }
                                        iH2 = 0;
                                        iH3 = 0;
                                        a.C0377a c0377a3 = aVar.f35211n;
                                        c0377a3.f35218c = bVar;
                                        c0377a3.f35219d = iF2;
                                        c0377a3.f35220e = iG2;
                                        c0377a3.f35221f = iF3;
                                        c0377a3.f35222g = iG3;
                                        c0377a3.f35223h = zE;
                                        c0377a3.f35224i = z10;
                                        c0377a3.j = zE2;
                                        c0377a3.f35225k = z11;
                                        c0377a3.f35226l = iG;
                                        c0377a3.f35227m = iF;
                                        c0377a3.f35228n = iH;
                                        c0377a3.f35229o = iH3;
                                        c0377a3.f35230p = iH2;
                                        c0377a3.f35216a = true;
                                        c0377a3.f35217b = true;
                                        aVar.f35208k = false;
                                    }
                                    return;
                                }
                                zE = false;
                                zE2 = false;
                                z10 = false;
                                if (aVar.f35207i == 5) {
                                    z11 = true;
                                } else {
                                    z11 = false;
                                }
                                if (z11) {
                                    iG = 0;
                                } else if (!lVar.d()) {
                                    return;
                                } else {
                                    iG = lVar.g();
                                }
                                i12 = bVar.f21567k;
                                if (i12 == 0) {
                                    if (i12 == 1) {
                                    }
                                    iH = 0;
                                    iH2 = 0;
                                    iF = 0;
                                } else {
                                    if (!lVar.c(i17)) {
                                        return;
                                    }
                                    iF = lVar.f(i17);
                                    if (z12) {
                                        iH = 0;
                                    } else {
                                        iH = 0;
                                    }
                                    iH2 = 0;
                                }
                                iH3 = 0;
                                a.C0377a c0377a4 = aVar.f35211n;
                                c0377a4.f35218c = bVar;
                                c0377a4.f35219d = iF2;
                                c0377a4.f35220e = iG2;
                                c0377a4.f35221f = iF3;
                                c0377a4.f35222g = iG3;
                                c0377a4.f35223h = zE;
                                c0377a4.f35224i = z10;
                                c0377a4.j = zE2;
                                c0377a4.f35225k = z11;
                                c0377a4.f35226l = iG;
                                c0377a4.f35227m = iF;
                                c0377a4.f35228n = iH;
                                c0377a4.f35229o = iH3;
                                c0377a4.f35230p = iH2;
                                c0377a4.f35216a = true;
                                c0377a4.f35217b = true;
                                aVar.f35208k = false;
                            }
                        }
                    }
                }
            }
        }
    }

    @Override // v5.j
    public final void b() {
        this.f35191g = 0L;
        this.f35197n = false;
        this.f35196m = -9223372036854775807L;
        d7.t.a(this.f35192h);
        this.f35188d.c();
        this.f35189e.c();
        this.f35190f.c();
        a aVar = this.f35194k;
        if (aVar != null) {
            aVar.f35208k = false;
            aVar.f35212o = false;
            a.C0377a c0377a = aVar.f35211n;
            c0377a.f35217b = false;
            c0377a.f35216a = false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0059  */
    /* JADX WARN: Code duplicated, block: B:81:0x020f  */
    /* JADX WARN: Code duplicated, block: B:82:0x0211  */
    /* JADX WARN: Code duplicated, block: B:87:0x0228  */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$PrimitiveArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // v5.j
    public final void c(d7.x xVar) {
        int i10;
        int i11;
        byte[] bArr;
        int i12;
        long j;
        long j10;
        int i13;
        long j11;
        int i14;
        int i15;
        int i16;
        int i17;
        boolean z10;
        d7.a.e(this.j);
        int i18 = j0.f21513a;
        int i19 = xVar.f21582b;
        int i20 = xVar.f21583c;
        byte[] bArr2 = xVar.f21581a;
        this.f35191g += (long) xVar.a();
        this.j.a(xVar.a(), xVar);
        while (true) {
            int iB = d7.t.b(bArr2, i19, i20, this.f35192h);
            if (iB == i20) {
                a(i19, bArr2, i20);
                return;
            }
            int i21 = iB + 3;
            int i22 = bArr2[i21] & 31;
            int i23 = iB - i19;
            if (i23 > 0) {
                a(i19, bArr2, iB);
            }
            int i24 = i20 - iB;
            long j12 = this.f35191g - ((long) i24);
            int i25 = i23 < 0 ? -i23 : 0;
            long j13 = this.f35196m;
            boolean z11 = this.f35195l;
            r rVar = this.f35188d;
            r rVar2 = this.f35189e;
            if (!z11 || this.f35194k.f35201c) {
                rVar.b(i25);
                rVar2.b(i25);
                if (this.f35195l) {
                    i10 = i24;
                    i11 = i20;
                    bArr = bArr2;
                    i12 = i21;
                    j = j12;
                    if (rVar.f35294c) {
                        d7.t.b bVarC = d7.t.c(3, rVar.f35295d, rVar.f35296e);
                        this.f35194k.f35202d.append(bVarC.f21561d, bVarC);
                        rVar.c();
                    } else if (rVar2.f35294c) {
                        b5.l lVar = new b5.l(rVar2.f35295d, 3, rVar2.f35296e);
                        lVar.l(8);
                        int iG = lVar.g();
                        int iG2 = lVar.g();
                        lVar.k();
                        this.f35194k.f35203e.append(iG, new d7.t.a(iG, iG2, lVar.e()));
                        rVar2.c();
                    }
                } else if (rVar.f35294c && rVar2.f35294c) {
                    ArrayList arrayList = new ArrayList();
                    arrayList.add(Arrays.copyOf(rVar.f35295d, rVar.f35296e));
                    arrayList.add(Arrays.copyOf(rVar2.f35295d, rVar2.f35296e));
                    i10 = i24;
                    d7.t.b bVarC2 = d7.t.c(3, rVar.f35295d, rVar.f35296e);
                    i11 = i20;
                    bArr = bArr2;
                    b5.l lVar2 = new b5.l(rVar2.f35295d, 3, rVar2.f35296e);
                    lVar2.l(8);
                    int iG3 = lVar2.g();
                    int iG4 = lVar2.g();
                    lVar2.k();
                    d7.t.a aVar = new d7.t.a(iG3, iG4, lVar2.e());
                    i12 = i21;
                    String strA = d7.c.a(bVarC2.f21558a, bVarC2.f21559b, bVarC2.f21560c);
                    l5.w wVar = this.j;
                    Format.b bVar = new Format.b();
                    j = j12;
                    bVar.f9439a = this.f35193i;
                    bVar.f9448k = MimeTypes.VIDEO_H264;
                    bVar.f9446h = strA;
                    bVar.f9453p = bVarC2.f21562e;
                    bVar.f9454q = bVarC2.f21563f;
                    bVar.f9457t = bVarC2.f21564g;
                    bVar.f9450m = arrayList;
                    wVar.b(new Format(bVar));
                    this.f35195l = true;
                    this.f35194k.f35202d.append(bVarC2.f21561d, bVarC2);
                    this.f35194k.f35203e.append(iG3, aVar);
                    rVar.c();
                    rVar2.c();
                } else {
                    i10 = i24;
                    i11 = i20;
                    bArr = bArr2;
                    i12 = i21;
                    j = j12;
                }
            } else {
                i10 = i24;
                i11 = i20;
                bArr = bArr2;
                i12 = i21;
                j = j12;
            }
            r rVar3 = this.f35190f;
            if (rVar3.b(i25)) {
                int iD = d7.t.d(rVar3.f35296e, rVar3.f35295d);
                byte[] bArr3 = rVar3.f35295d;
                d7.x xVar2 = this.f35198o;
                xVar2.y(iD, bArr3);
                xVar2.A(4);
                l5.b.a(j13, xVar2, this.f35185a.f35345b);
            }
            a aVar2 = this.f35194k;
            boolean z12 = this.f35195l;
            boolean z13 = this.f35197n;
            if (aVar2.f35207i == 9) {
                if (z12 && aVar2.f35212o) {
                    j10 = aVar2.j;
                    i13 = i10 + ((int) (j - j10));
                    j11 = aVar2.f35214q;
                    if (j11 != -9223372036854775807L) {
                        aVar2.f35199a.d(j11, aVar2.f35215r ? 1 : 0, (int) (j10 - aVar2.f35213p), i13, null);
                    }
                }
                aVar2.f35213p = aVar2.j;
                aVar2.f35214q = aVar2.f35209l;
                aVar2.f35215r = false;
                aVar2.f35212o = true;
            } else if (aVar2.f35201c) {
                a.C0377a c0377a = aVar2.f35211n;
                a.C0377a c0377a2 = aVar2.f35210m;
                if (c0377a.f35216a) {
                    if (c0377a2.f35216a) {
                        d7.t.b bVar2 = c0377a.f35218c;
                        d7.a.e(bVar2);
                        d7.t.b bVar3 = c0377a2.f35218c;
                        d7.a.e(bVar3);
                        int i26 = bVar3.f21567k;
                        if (c0377a.f35221f != c0377a2.f35221f || c0377a.f35222g != c0377a2.f35222g || c0377a.f35223h != c0377a2.f35223h || ((c0377a.f35224i && c0377a2.f35224i && c0377a.j != c0377a2.j) || (((i15 = c0377a.f35219d) != (i16 = c0377a2.f35219d) && (i15 == 0 || i16 == 0)) || (((i17 = bVar2.f21567k) == 0 && i26 == 0 && (c0377a.f35227m != c0377a2.f35227m || c0377a.f35228n != c0377a2.f35228n)) || ((i17 == 1 && i26 == 1 && (c0377a.f35229o != c0377a2.f35229o || c0377a.f35230p != c0377a2.f35230p)) || (z10 = c0377a.f35225k) != c0377a2.f35225k || (z10 && c0377a.f35226l != c0377a2.f35226l)))))) {
                            if (z12) {
                                j10 = aVar2.j;
                                i13 = i10 + ((int) (j - j10));
                                j11 = aVar2.f35214q;
                                if (j11 != -9223372036854775807L) {
                                    aVar2.f35199a.d(j11, aVar2.f35215r ? 1 : 0, (int) (j10 - aVar2.f35213p), i13, null);
                                }
                            }
                            aVar2.f35213p = aVar2.j;
                            aVar2.f35214q = aVar2.f35209l;
                            aVar2.f35215r = false;
                            aVar2.f35212o = true;
                        }
                    } else {
                        if (z12) {
                            j10 = aVar2.j;
                            i13 = i10 + ((int) (j - j10));
                            j11 = aVar2.f35214q;
                            if (j11 != -9223372036854775807L) {
                                aVar2.f35199a.d(j11, aVar2.f35215r ? 1 : 0, (int) (j10 - aVar2.f35213p), i13, null);
                            }
                        }
                        aVar2.f35213p = aVar2.j;
                        aVar2.f35214q = aVar2.f35209l;
                        aVar2.f35215r = false;
                        aVar2.f35212o = true;
                    }
                }
            }
            if (aVar2.f35200b) {
                a.C0377a c0377a3 = aVar2.f35211n;
                z13 = c0377a3.f35217b && ((i14 = c0377a3.f35220e) == 7 || i14 == 2);
            }
            boolean z14 = aVar2.f35215r;
            int i27 = aVar2.f35207i;
            boolean z15 = z14 | (i27 == 5 || (z13 && i27 == 1));
            aVar2.f35215r = z15;
            if (z15) {
                this.f35197n = false;
            }
            long j14 = this.f35196m;
            if (!this.f35195l || this.f35194k.f35201c) {
                rVar.d(i22);
                rVar2.d(i22);
            }
            rVar3.d(i22);
            a aVar3 = this.f35194k;
            aVar3.f35207i = i22;
            aVar3.f35209l = j14;
            aVar3.j = j;
            if ((aVar3.f35200b && i22 == 1) || (aVar3.f35201c && (i22 == 5 || i22 == 1 || i22 == 2))) {
                a.C0377a c0377a4 = aVar3.f35210m;
                aVar3.f35210m = aVar3.f35211n;
                aVar3.f35211n = c0377a4;
                c0377a4.f35217b = false;
                c0377a4.f35216a = false;
                aVar3.f35206h = 0;
                aVar3.f35208k = true;
            }
            i20 = i11;
            bArr2 = bArr;
            i19 = i12;
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        this.f35193i = cVar.f35087e;
        cVar.b();
        l5.w wVarB = jVar.b(cVar.f35086d, 2);
        this.j = wVarB;
        this.f35194k = new a(wVarB, this.f35186b, this.f35187c);
        this.f35185a.a(jVar, cVar);
    }

    @Override // v5.j
    public final void e() {
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if (j != -9223372036854775807L) {
            this.f35196m = j;
        }
        this.f35197n = ((i10 & 2) != 0) | this.f35197n;
    }
}
