package v5;

import com.google.android.exoplayer2.Format;
import com.unity3d.services.core.device.MimeTypes;
import d7.j0;
import java.util.Collections;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: loaded from: classes.dex */
public final class n implements j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final z f35231a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public String f35232b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public l5.w f35233c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public a f35234d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public boolean f35235e;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f35241l;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean[] f35236f = new boolean[3];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final r f35237g = new r(32);

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final r f35238h = new r(33);

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final r f35239i = new r(34);
    public final r j = new r(39);

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final r f35240k = new r(40);

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f35242m = -9223372036854775807L;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final d7.x f35243n = new d7.x();

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final l5.w f35244a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f35245b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f35246c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f35247d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f35248e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f35249f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f35250g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f35251h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f35252i;
        public boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public long f35253k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public long f35254l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public boolean f35255m;

        public a(l5.w wVar) {
            this.f35244a = wVar;
        }
    }

    public n(z zVar) {
        this.f35231a = zVar;
    }

    @RequiresNonNull({"sampleReader"})
    public final void a(int i10, byte[] bArr, int i11) {
        a aVar = this.f35234d;
        if (aVar.f35249f) {
            int i12 = aVar.f35247d;
            int i13 = (i10 + 2) - i12;
            if (i13 < i11) {
                aVar.f35250g = (bArr[i13] & 128) != 0;
                aVar.f35249f = false;
            } else {
                aVar.f35247d = (i11 - i10) + i12;
            }
        }
        if (!this.f35235e) {
            this.f35237g.a(i10, bArr, i11);
            this.f35238h.a(i10, bArr, i11);
            this.f35239i.a(i10, bArr, i11);
        }
        this.j.a(i10, bArr, i11);
        this.f35240k.a(i10, bArr, i11);
    }

    @Override // v5.j
    public final void b() {
        this.f35241l = 0L;
        this.f35242m = -9223372036854775807L;
        d7.t.a(this.f35236f);
        this.f35237g.c();
        this.f35238h.c();
        this.f35239i.c();
        this.j.c();
        this.f35240k.c();
        a aVar = this.f35234d;
        if (aVar != null) {
            aVar.f35249f = false;
            aVar.f35250g = false;
            aVar.f35251h = false;
            aVar.f35252i = false;
            aVar.j = false;
        }
    }

    /* JADX WARN: Code duplicated, block: B:144:0x02f0  */
    /* JADX WARN: Code duplicated, block: B:185:0x0408  */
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
        r rVar;
        boolean z10;
        int i10;
        float f10;
        d7.a.e(this.f35233c);
        int i11 = j0.f21513a;
        while (xVar.a() > 0) {
            int i12 = xVar.f21582b;
            int i13 = xVar.f21583c;
            byte[] bArr = xVar.f21581a;
            this.f35241l += (long) xVar.a();
            this.f35233c.a(xVar.a(), xVar);
            while (i12 < i13) {
                int iB = d7.t.b(bArr, i12, i13, this.f35236f);
                if (iB == i13) {
                    a(i12, bArr, i13);
                    return;
                }
                int i14 = iB + 3;
                int i15 = (bArr[i14] & 126) >> 1;
                int i16 = iB - i12;
                if (i16 > 0) {
                    a(i12, bArr, iB);
                }
                int i17 = i13 - iB;
                long j = this.f35241l - ((long) i17);
                int i18 = i16 < 0 ? -i16 : 0;
                long j10 = this.f35242m;
                l5.w[] wVarArr = this.f35231a.f35345b;
                a aVar = this.f35234d;
                boolean z11 = this.f35235e;
                if (aVar.j && aVar.f35250g) {
                    aVar.f35255m = aVar.f35246c;
                    aVar.j = false;
                } else if (aVar.f35251h || aVar.f35250g) {
                    if (z11 && aVar.f35252i) {
                        long j11 = aVar.f35245b;
                        int i19 = i17 + ((int) (j - j11));
                        long j12 = aVar.f35254l;
                        if (j12 != -9223372036854775807L) {
                            aVar.f35244a.d(j12, aVar.f35255m ? 1 : 0, (int) (j11 - aVar.f35253k), i19, null);
                        }
                    }
                    aVar.f35253k = aVar.f35245b;
                    aVar.f35254l = aVar.f35248e;
                    aVar.f35255m = aVar.f35246c;
                    aVar.f35252i = true;
                }
                boolean z12 = this.f35235e;
                r rVar2 = this.f35237g;
                r rVar3 = this.f35238h;
                r rVar4 = this.f35239i;
                if (!z12) {
                    rVar2.b(i18);
                    rVar3.b(i18);
                    rVar4.b(i18);
                    if (rVar2.f35294c && rVar3.f35294c && rVar4.f35294c) {
                        l5.w wVar = this.f35233c;
                        String str = this.f35232b;
                        int i20 = rVar2.f35296e;
                        byte[] bArr2 = new byte[rVar3.f35296e + i20 + rVar4.f35296e];
                        System.arraycopy(rVar2.f35295d, 0, bArr2, 0, i20);
                        System.arraycopy(rVar3.f35295d, 0, bArr2, rVar2.f35296e, rVar3.f35296e);
                        System.arraycopy(rVar4.f35295d, 0, bArr2, rVar2.f35296e + rVar3.f35296e, rVar4.f35296e);
                        b5.l lVar = new b5.l(rVar3.f35295d, 0, rVar3.f35296e);
                        lVar.l(44);
                        int iF = lVar.f(3);
                        lVar.k();
                        lVar.l(88);
                        lVar.l(8);
                        int i21 = 0;
                        for (int i22 = 0; i22 < iF; i22++) {
                            if (lVar.e()) {
                                i21 += 89;
                            }
                            if (lVar.e()) {
                                i21 += 8;
                            }
                        }
                        lVar.l(i21);
                        if (iF > 0) {
                            lVar.l((8 - iF) * 2);
                        }
                        lVar.g();
                        int iG = lVar.g();
                        if (iG == 3) {
                            lVar.k();
                        }
                        int iG2 = lVar.g();
                        int iG3 = lVar.g();
                        if (lVar.e()) {
                            int iG4 = lVar.g();
                            int iG5 = lVar.g();
                            int iG6 = lVar.g();
                            int iG7 = lVar.g();
                            iG2 -= (iG4 + iG5) * ((iG == 1 || iG == 2) ? 2 : 1);
                            iG3 -= (iG6 + iG7) * (iG == 1 ? 2 : 1);
                        }
                        int i23 = iG2;
                        lVar.g();
                        lVar.g();
                        int iG8 = lVar.g();
                        for (int i24 = lVar.e() ? 0 : iF; i24 <= iF; i24++) {
                            lVar.g();
                            lVar.g();
                            lVar.g();
                        }
                        lVar.g();
                        lVar.g();
                        lVar.g();
                        lVar.g();
                        lVar.g();
                        lVar.g();
                        if (lVar.e() && lVar.e()) {
                            int i25 = 0;
                            for (int i26 = 4; i25 < i26; i26 = 4) {
                                byte[] bArr3 = bArr2;
                                for (int i27 = 0; i27 < 6; i27 += i25 == 3 ? 3 : 1) {
                                    if (lVar.e()) {
                                        int iMin = Math.min(64, 1 << ((i25 << 1) + 4));
                                        if (i25 > 1) {
                                            lVar.h();
                                        }
                                        for (int i28 = 0; i28 < iMin; i28++) {
                                            lVar.h();
                                        }
                                    } else {
                                        lVar.g();
                                    }
                                }
                                i25++;
                                bArr2 = bArr3;
                            }
                        }
                        byte[] bArr4 = bArr2;
                        lVar.l(2);
                        if (lVar.e()) {
                            lVar.l(8);
                            lVar.g();
                            lVar.g();
                            lVar.k();
                        }
                        int i29 = 0;
                        int i30 = 0;
                        boolean zE = false;
                        for (int iG9 = lVar.g(); i29 < iG9; iG9 = iG9) {
                            if (i29 != 0) {
                                zE = lVar.e();
                            }
                            if (zE) {
                                lVar.k();
                                lVar.g();
                                for (int i31 = 0; i31 <= i30; i31++) {
                                    if (lVar.e()) {
                                        lVar.k();
                                    }
                                }
                            } else {
                                int iG10 = lVar.g();
                                int iG11 = lVar.g();
                                int i32 = iG10 + iG11;
                                for (int i33 = 0; i33 < iG10; i33++) {
                                    lVar.g();
                                    lVar.k();
                                }
                                for (int i34 = 0; i34 < iG11; i34++) {
                                    lVar.g();
                                    lVar.k();
                                }
                                i30 = i32;
                            }
                            i29++;
                        }
                        if (lVar.e()) {
                            for (int i35 = 0; i35 < lVar.g(); i35++) {
                                lVar.l(iG8 + 5);
                            }
                        }
                        lVar.l(2);
                        if (lVar.e()) {
                            if (lVar.e()) {
                                int iF2 = lVar.f(8);
                                if (iF2 == 255) {
                                    int iF3 = lVar.f(16);
                                    int iF4 = lVar.f(16);
                                    if (iF3 == 0 || iF4 == 0) {
                                        f10 = 1.0f;
                                    } else {
                                        f10 = iF3 / iF4;
                                    }
                                } else if (iF2 < 17) {
                                    f10 = d7.t.f21553b[iF2];
                                } else {
                                    a9.b.e(iF2, "Unexpected aspect_ratio_idc value: ", "H265Reader");
                                    f10 = 1.0f;
                                }
                            } else {
                                f10 = 1.0f;
                            }
                            if (lVar.e()) {
                                lVar.k();
                            }
                            if (lVar.e()) {
                                lVar.l(4);
                                if (lVar.e()) {
                                    lVar.l(24);
                                }
                            }
                            if (lVar.e()) {
                                lVar.g();
                                lVar.g();
                            }
                            lVar.k();
                            if (lVar.e()) {
                                iG3 *= 2;
                            }
                            i10 = iG3;
                        } else {
                            i10 = iG3;
                            f10 = 1.0f;
                        }
                        byte[] bArr5 = rVar3.f35295d;
                        int i36 = rVar3.f35296e;
                        lVar.f4519b = bArr5;
                        lVar.f4521d = 0;
                        lVar.f4520c = i36;
                        lVar.f4522e = 0;
                        lVar.a();
                        lVar.l(24);
                        String strB = d7.c.b(lVar);
                        Format.b bVar = new Format.b();
                        bVar.f9439a = str;
                        bVar.f9448k = MimeTypes.VIDEO_H265;
                        bVar.f9446h = strB;
                        bVar.f9453p = i23;
                        bVar.f9454q = i10;
                        bVar.f9457t = f10;
                        bVar.f9450m = Collections.singletonList(bArr4);
                        wVar.b(new Format(bVar));
                        this.f35235e = true;
                    }
                }
                r rVar5 = this.j;
                boolean zB = rVar5.b(i18);
                d7.x xVar2 = this.f35243n;
                if (zB) {
                    xVar2.y(d7.t.d(rVar5.f35296e, rVar5.f35295d), rVar5.f35295d);
                    xVar2.B(5);
                    l5.b.a(j10, xVar2, wVarArr);
                }
                r rVar6 = this.f35240k;
                if (rVar6.b(i18)) {
                    xVar2.y(d7.t.d(rVar6.f35296e, rVar6.f35295d), rVar6.f35295d);
                    xVar2.B(5);
                    l5.b.a(j10, xVar2, wVarArr);
                }
                long j13 = this.f35242m;
                a aVar2 = this.f35234d;
                boolean z13 = this.f35235e;
                aVar2.f35250g = false;
                aVar2.f35251h = false;
                aVar2.f35248e = j13;
                aVar2.f35247d = 0;
                aVar2.f35245b = j;
                if (i15 < 32 || i15 == 40) {
                    rVar = rVar3;
                    z10 = false;
                } else {
                    if (!aVar2.f35252i || aVar2.j) {
                        rVar = rVar3;
                        z10 = false;
                    } else {
                        if (z13) {
                            long j14 = aVar2.f35254l;
                            if (j14 == -9223372036854775807L) {
                                rVar = rVar3;
                            } else {
                                rVar = rVar3;
                                aVar2.f35244a.d(j14, aVar2.f35255m ? 1 : 0, (int) (j - aVar2.f35253k), i17, null);
                            }
                        } else {
                            rVar = rVar3;
                        }
                        z10 = false;
                        aVar2.f35252i = false;
                    }
                    if ((32 <= i15 && i15 <= 35) || i15 == 39) {
                        aVar2.f35251h = !aVar2.j;
                        aVar2.j = true;
                    }
                }
                boolean z14 = i15 >= 16 && i15 <= 21;
                aVar2.f35246c = z14;
                if (z14 || i15 <= 9) {
                    z10 = true;
                }
                aVar2.f35249f = z10;
                if (!this.f35235e) {
                    rVar2.d(i15);
                    rVar.d(i15);
                    rVar4.d(i15);
                }
                rVar5.d(i15);
                rVar6.d(i15);
                i13 = i13;
                bArr = bArr;
                i12 = i14;
            }
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        this.f35232b = cVar.f35087e;
        cVar.b();
        l5.w wVarB = jVar.b(cVar.f35086d, 2);
        this.f35233c = wVarB;
        this.f35234d = new a(wVarB);
        this.f35231a.a(jVar, cVar);
    }

    @Override // v5.j
    public final void e() {
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if (j != -9223372036854775807L) {
            this.f35242m = j;
        }
    }
}
