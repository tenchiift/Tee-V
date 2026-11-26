package n4;

import android.util.SparseArray;
import com.google.android.exoplayer.MediaFormat;
import com.google.android.gms.common.api.internal.z;
import com.unity3d.services.core.device.MimeTypes;
import java.util.ArrayList;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class g extends e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f28660b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z f28661c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean[] f28662d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f28663e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final k f28664f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final k f28665g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final k f28666h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f28667i;
    public long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final b5.m f28668k;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final i4.m f28669a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f28670b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f28671c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final b5.l f28672d;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public byte[] f28675g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f28676h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f28677i;
        public long j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f28678k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public long f28679l;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public C0284a f28681n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public boolean f28682o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public long f28683p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public long f28684q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public boolean f28685r;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final SparseArray<b5.k.b> f28673e = new SparseArray<>();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final SparseArray<b5.k.a> f28674f = new SparseArray<>();

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public C0284a f28680m = new C0284a();

        /* JADX INFO: renamed from: n4.g$a$a, reason: collision with other inner class name */
        public static final class C0284a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public boolean f28686a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public boolean f28687b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public b5.k.b f28688c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public int f28689d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public int f28690e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public int f28691f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public int f28692g;

            /* JADX INFO: renamed from: h, reason: collision with root package name */
            public boolean f28693h;

            /* JADX INFO: renamed from: i, reason: collision with root package name */
            public boolean f28694i;
            public boolean j;

            /* JADX INFO: renamed from: k, reason: collision with root package name */
            public boolean f28695k;

            /* JADX INFO: renamed from: l, reason: collision with root package name */
            public int f28696l;

            /* JADX INFO: renamed from: m, reason: collision with root package name */
            public int f28697m;

            /* JADX INFO: renamed from: n, reason: collision with root package name */
            public int f28698n;

            /* JADX INFO: renamed from: o, reason: collision with root package name */
            public int f28699o;

            /* JADX INFO: renamed from: p, reason: collision with root package name */
            public int f28700p;
        }

        public a(i4.m mVar, boolean z10, boolean z11) {
            this.f28669a = mVar;
            this.f28670b = z10;
            this.f28671c = z11;
            C0284a c0284a = new C0284a();
            this.f28681n = c0284a;
            this.f28672d = new b5.l();
            this.f28675g = new byte[128];
            this.f28678k = false;
            this.f28682o = false;
            c0284a.f28687b = false;
            c0284a.f28686a = false;
        }
    }

    public g(i4.m mVar, z zVar, boolean z10, boolean z11) {
        super(mVar);
        this.f28661c = zVar;
        this.f28662d = new boolean[3];
        this.f28663e = new a(mVar, z10, z11);
        this.f28664f = new k(7);
        this.f28665g = new k(8);
        this.f28666h = new k(6);
        this.f28668k = new b5.m();
    }

    public static b5.l f(k kVar) {
        b5.l lVar = new b5.l(kVar.f28740d, b5.k.e(kVar.f28741e, kVar.f28740d));
        lVar.l(32);
        return lVar;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0219  */
    /* JADX WARN: Code duplicated, block: B:21:0x005a  */
    /* JADX WARN: Code duplicated, block: B:85:0x01ca  */
    /* JADX WARN: Code duplicated, block: B:87:0x01ce  */
    /* JADX WARN: Code duplicated, block: B:88:0x01ee  */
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
    @Override // n4.e
    public final void a(b5.m mVar) {
        int i10;
        byte[] bArr;
        int i11;
        int i12;
        boolean z10;
        int i13;
        int i14;
        int i15;
        int i16;
        boolean z11;
        boolean z12;
        if (mVar.a() <= 0) {
            return;
        }
        int i17 = mVar.f4524b;
        int i18 = mVar.f4525c;
        byte[] bArr2 = mVar.f4523a;
        this.f28667i += (long) mVar.a();
        int iA = mVar.a();
        i4.m mVar2 = this.f28644a;
        mVar2.i(iA, mVar);
        while (true) {
            int iB = b5.k.b(bArr2, i17, i18, this.f28662d);
            if (iB == i18) {
                e(i17, bArr2, i18);
                return;
            }
            int i19 = iB + 3;
            int i20 = bArr2[i19] & 31;
            int i21 = iB - i17;
            if (i21 > 0) {
                e(i17, bArr2, iB);
            }
            int i22 = i18 - iB;
            long j = this.f28667i - ((long) i22);
            int i23 = i21 < 0 ? -i21 : 0;
            long j10 = this.j;
            boolean z13 = this.f28660b;
            k kVar = this.f28664f;
            k kVar2 = this.f28665g;
            a aVar = this.f28663e;
            if (!z13 || aVar.f28671c) {
                kVar.b(i23);
                kVar2.b(i23);
                if (this.f28660b) {
                    i10 = i18;
                    bArr = bArr2;
                    i11 = i19;
                    if (kVar.f28739c) {
                        b5.k.b bVarD = b5.k.d(f(kVar));
                        aVar.f28673e.append(bVarD.f4509a, bVarD);
                        kVar.c();
                    } else if (kVar2.f28739c) {
                        b5.l lVarF = f(kVar2);
                        int iG = lVarF.g();
                        int iG2 = lVarF.g();
                        lVarF.l(1);
                        aVar.f28674f.append(iG, new b5.k.a(iG, iG2, lVarF.e()));
                        kVar2.c();
                    }
                } else if (kVar.f28739c && kVar2.f28739c) {
                    ArrayList arrayList = new ArrayList();
                    i10 = i18;
                    arrayList.add(Arrays.copyOf(kVar.f28740d, kVar.f28741e));
                    arrayList.add(Arrays.copyOf(kVar2.f28740d, kVar2.f28741e));
                    b5.k.b bVarD2 = b5.k.d(f(kVar));
                    b5.l lVarF2 = f(kVar2);
                    bArr = bArr2;
                    int iG3 = lVarF2.g();
                    i11 = i19;
                    int iG4 = lVarF2.g();
                    lVarF2.l(1);
                    b5.k.a aVar2 = new b5.k.a(iG3, iG4, lVarF2.e());
                    mVar2.h(MediaFormat.h(MimeTypes.VIDEO_H264, -1L, bVarD2.f4510b, bVarD2.f4511c, arrayList, bVarD2.f4512d));
                    this.f28660b = true;
                    aVar.f28673e.append(bVarD2.f4509a, bVarD2);
                    aVar.f28674f.append(iG3, aVar2);
                    kVar.c();
                    kVar2.c();
                } else {
                    i10 = i18;
                    bArr = bArr2;
                    i11 = i19;
                }
            } else {
                i10 = i18;
                bArr = bArr2;
                i11 = i19;
            }
            k kVar3 = this.f28666h;
            if (kVar3.b(i23)) {
                int iE = b5.k.e(kVar3.f28741e, kVar3.f28740d);
                byte[] bArr3 = kVar3.f28740d;
                b5.m mVar3 = this.f28668k;
                mVar3.u(iE, bArr3);
                mVar3.w(4);
                this.f28661c.b(j10, mVar3);
            }
            int i24 = aVar.f28677i;
            boolean z14 = aVar.f28670b;
            boolean z15 = aVar.f28671c;
            if (i24 == 9) {
                if (aVar.f28682o) {
                    long j11 = aVar.j;
                    aVar.f28669a.g(aVar.f28684q, aVar.f28685r ? 1 : 0, (int) (j11 - aVar.f28683p), i22 + ((int) (j - j11)), null);
                }
                aVar.f28683p = aVar.j;
                aVar.f28684q = aVar.f28679l;
                aVar.f28685r = false;
                i12 = 1;
                aVar.f28682o = true;
            } else {
                if (z15) {
                    a.C0284a c0284a = aVar.f28681n;
                    a.C0284a c0284a2 = aVar.f28680m;
                    if (c0284a.f28686a && (!c0284a2.f28686a || c0284a.f28691f != c0284a2.f28691f || c0284a.f28692g != c0284a2.f28692g || c0284a.f28693h != c0284a2.f28693h || ((c0284a.f28694i && c0284a2.f28694i && c0284a.j != c0284a2.j) || (((i14 = c0284a.f28689d) != (i15 = c0284a2.f28689d) && (i14 == 0 || i15 == 0)) || (((i16 = c0284a.f28688c.f4516h) == 0 && c0284a2.f28688c.f4516h == 0 && (c0284a.f28697m != c0284a2.f28697m || c0284a.f28698n != c0284a2.f28698n)) || ((i16 == 1 && c0284a2.f28688c.f4516h == 1 && (c0284a.f28699o != c0284a2.f28699o || c0284a.f28700p != c0284a2.f28700p)) || (z11 = c0284a.f28695k) != (z12 = c0284a2.f28695k) || (z11 && z12 && c0284a.f28696l != c0284a2.f28696l))))))) {
                        if (aVar.f28682o) {
                            long j12 = aVar.j;
                            aVar.f28669a.g(aVar.f28684q, aVar.f28685r ? 1 : 0, (int) (j12 - aVar.f28683p), i22 + ((int) (j - j12)), null);
                        }
                        aVar.f28683p = aVar.j;
                        aVar.f28684q = aVar.f28679l;
                        aVar.f28685r = false;
                        i12 = 1;
                        aVar.f28682o = true;
                    }
                }
                z14 = z14;
                i12 = 1;
            }
            boolean z16 = aVar.f28685r;
            int i25 = aVar.f28677i;
            if (i25 == 5) {
                z10 = true;
            } else {
                if (z14 && i25 == i12) {
                    a.C0284a c0284a3 = aVar.f28681n;
                    if (c0284a3.f28687b && ((i13 = c0284a3.f28690e) == 7 || i13 == 2)) {
                        z10 = true;
                    }
                }
                z10 = false;
            }
            aVar.f28685r = z16 | z10;
            long j13 = this.j;
            if (!this.f28660b || z15) {
                kVar.d(i20);
                kVar2.d(i20);
            }
            kVar3.d(i20);
            aVar.f28677i = i20;
            aVar.f28679l = j13;
            aVar.j = j;
            if ((z14 && i20 == 1) || (z15 && (i20 == 5 || i20 == 1 || i20 == 2))) {
                a.C0284a c0284a4 = aVar.f28680m;
                aVar.f28680m = aVar.f28681n;
                aVar.f28681n = c0284a4;
                c0284a4.f28687b = false;
                c0284a4.f28686a = false;
                aVar.f28676h = 0;
                aVar.f28678k = true;
            }
            i18 = i10;
            bArr2 = bArr;
            i17 = i11;
        }
    }

    @Override // n4.e
    public final void b() {
    }

    @Override // n4.e
    public final void c(long j, boolean z10) {
        this.j = j;
    }

    @Override // n4.e
    public final void d() {
        b5.k.a(this.f28662d);
        this.f28664f.c();
        this.f28665g.c();
        this.f28666h.c();
        a aVar = this.f28663e;
        aVar.f28678k = false;
        aVar.f28682o = false;
        a.C0284a c0284a = aVar.f28681n;
        c0284a.f28687b = false;
        c0284a.f28686a = false;
        this.f28667i = 0L;
    }

    /* JADX WARN: Code duplicated, block: B:106:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:107:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:57:0x00fb  */
    /* JADX WARN: Code duplicated, block: B:58:0x00fd  */
    /* JADX WARN: Code duplicated, block: B:60:0x0100  */
    /* JADX WARN: Code duplicated, block: B:63:0x0107  */
    /* JADX WARN: Code duplicated, block: B:64:0x010c  */
    /* JADX WARN: Code duplicated, block: B:67:0x0111  */
    /* JADX WARN: Code duplicated, block: B:70:0x011a  */
    /* JADX WARN: Code duplicated, block: B:80:0x0134  */
    public final void e(int i10, byte[] bArr, int i11) {
        boolean zE;
        boolean zE2;
        boolean z10;
        boolean z11;
        int iG;
        int i12;
        int iF;
        int i13;
        int iH;
        int iH2;
        int iB;
        int i14;
        boolean z12 = this.f28660b;
        a aVar = this.f28663e;
        if (!z12 || aVar.f28671c) {
            this.f28664f.a(i10, bArr, i11);
            this.f28665g.a(i10, bArr, i11);
        }
        this.f28666h.a(i10, bArr, i11);
        SparseArray<b5.k.a> sparseArray = aVar.f28674f;
        b5.l lVar = aVar.f28672d;
        if (aVar.f28678k) {
            int i15 = i11 - i10;
            byte[] bArr2 = aVar.f28675g;
            int length = bArr2.length;
            int i16 = aVar.f28676h + i15;
            if (length < i16) {
                aVar.f28675g = Arrays.copyOf(bArr2, i16 * 2);
            }
            System.arraycopy(bArr, i10, aVar.f28675g, aVar.f28676h, i15);
            int i17 = aVar.f28676h + i15;
            aVar.f28676h = i17;
            lVar.f4519b = aVar.f28675g;
            lVar.f4520c = 0;
            lVar.f4521d = 0;
            lVar.f4522e = i17;
            if (lVar.b() < 8) {
                return;
            }
            lVar.l(1);
            int iF2 = lVar.f(2);
            lVar.l(5);
            if (lVar.d()) {
                lVar.g();
                if (lVar.d()) {
                    int iG2 = lVar.g();
                    if (!aVar.f28671c) {
                        aVar.f28678k = false;
                        a.C0284a c0284a = aVar.f28681n;
                        c0284a.f28690e = iG2;
                        c0284a.f28687b = true;
                        return;
                    }
                    if (lVar.d()) {
                        int iG3 = lVar.g();
                        if (sparseArray.indexOfKey(iG3) < 0) {
                            aVar.f28678k = false;
                            return;
                        }
                        b5.k.a aVar2 = sparseArray.get(iG3);
                        SparseArray<b5.k.b> sparseArray2 = aVar.f28673e;
                        int i18 = aVar2.f4507a;
                        boolean z13 = aVar2.f4508b;
                        b5.k.b bVar = sparseArray2.get(i18);
                        if (bVar.f4513e) {
                            if (lVar.b() < 2) {
                                return;
                            } else {
                                lVar.l(2);
                            }
                        }
                        int iB2 = lVar.b();
                        int i19 = bVar.f4515g;
                        if (iB2 < i19) {
                            return;
                        }
                        int iF3 = lVar.f(i19);
                        if (!bVar.f4514f) {
                            if (lVar.b() < 1) {
                                return;
                            }
                            zE = lVar.e();
                            if (zE) {
                                if (lVar.b() < 1) {
                                    return;
                                }
                                zE2 = lVar.e();
                                z10 = true;
                            }
                            if (aVar.f28677i == 5) {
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
                            i12 = bVar.f4516h;
                            if (i12 == 0) {
                                iB = lVar.b();
                                i14 = bVar.f4517i;
                                if (iB < i14) {
                                    return;
                                }
                                iF = lVar.f(i14);
                                if (!z13 && !zE) {
                                    if (!lVar.d()) {
                                        return;
                                    }
                                    iH2 = lVar.h();
                                    i13 = 0;
                                }
                                iH = 0;
                                a.C0284a c0284a2 = aVar.f28681n;
                                c0284a2.f28688c = bVar;
                                c0284a2.f28689d = iF2;
                                c0284a2.f28690e = iG2;
                                c0284a2.f28691f = iF3;
                                c0284a2.f28692g = iG3;
                                c0284a2.f28693h = zE;
                                c0284a2.f28694i = z10;
                                c0284a2.j = zE2;
                                c0284a2.f28695k = z11;
                                c0284a2.f28696l = iG;
                                c0284a2.f28697m = iF;
                                c0284a2.f28698n = iH2;
                                c0284a2.f28699o = i13;
                                c0284a2.f28700p = iH;
                                c0284a2.f28686a = true;
                                c0284a2.f28687b = true;
                                aVar.f28678k = false;
                            }
                            if (i12 == 1 || bVar.j) {
                                iF = 0;
                            } else {
                                if (!lVar.d()) {
                                    return;
                                }
                                int iH3 = lVar.h();
                                if (!z13 || zE) {
                                    i13 = iH3;
                                    iF = 0;
                                    iH2 = 0;
                                    iH = 0;
                                } else {
                                    if (!lVar.d()) {
                                        return;
                                    }
                                    iH = lVar.h();
                                    iH2 = 0;
                                    i13 = iH3;
                                    iF = 0;
                                }
                            }
                            a.C0284a c0284a3 = aVar.f28681n;
                            c0284a3.f28688c = bVar;
                            c0284a3.f28689d = iF2;
                            c0284a3.f28690e = iG2;
                            c0284a3.f28691f = iF3;
                            c0284a3.f28692g = iG3;
                            c0284a3.f28693h = zE;
                            c0284a3.f28694i = z10;
                            c0284a3.j = zE2;
                            c0284a3.f28695k = z11;
                            c0284a3.f28696l = iG;
                            c0284a3.f28697m = iF;
                            c0284a3.f28698n = iH2;
                            c0284a3.f28699o = i13;
                            c0284a3.f28700p = iH;
                            c0284a3.f28686a = true;
                            c0284a3.f28687b = true;
                            aVar.f28678k = false;
                            i13 = 0;
                            iH2 = 0;
                            iH = 0;
                            a.C0284a c0284a4 = aVar.f28681n;
                            c0284a4.f28688c = bVar;
                            c0284a4.f28689d = iF2;
                            c0284a4.f28690e = iG2;
                            c0284a4.f28691f = iF3;
                            c0284a4.f28692g = iG3;
                            c0284a4.f28693h = zE;
                            c0284a4.f28694i = z10;
                            c0284a4.j = zE2;
                            c0284a4.f28695k = z11;
                            c0284a4.f28696l = iG;
                            c0284a4.f28697m = iF;
                            c0284a4.f28698n = iH2;
                            c0284a4.f28699o = i13;
                            c0284a4.f28700p = iH;
                            c0284a4.f28686a = true;
                            c0284a4.f28687b = true;
                            aVar.f28678k = false;
                        }
                        zE = false;
                        zE2 = false;
                        z10 = false;
                        if (aVar.f28677i == 5) {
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
                        i12 = bVar.f4516h;
                        if (i12 == 0) {
                            iB = lVar.b();
                            i14 = bVar.f4517i;
                            if (iB < i14) {
                                return;
                            }
                            iF = lVar.f(i14);
                            if (!z13) {
                            }
                        } else {
                            if (i12 == 1) {
                            }
                            iF = 0;
                        }
                        i13 = 0;
                        iH2 = 0;
                        iH = 0;
                        a.C0284a c0284a5 = aVar.f28681n;
                        c0284a5.f28688c = bVar;
                        c0284a5.f28689d = iF2;
                        c0284a5.f28690e = iG2;
                        c0284a5.f28691f = iF3;
                        c0284a5.f28692g = iG3;
                        c0284a5.f28693h = zE;
                        c0284a5.f28694i = z10;
                        c0284a5.j = zE2;
                        c0284a5.f28695k = z11;
                        c0284a5.f28696l = iG;
                        c0284a5.f28697m = iF;
                        c0284a5.f28698n = iH2;
                        c0284a5.f28699o = i13;
                        c0284a5.f28700p = iH;
                        c0284a5.f28686a = true;
                        c0284a5.f28687b = true;
                        aVar.f28678k = false;
                    }
                }
            }
        }
    }
}
