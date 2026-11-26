package n4;

import android.util.Log;
import com.google.android.exoplayer.MediaFormat;
import com.google.android.gms.common.api.internal.z;
import com.unity3d.services.core.device.MimeTypes;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class h extends e {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f28701b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z f28702c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean[] f28703d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final k f28704e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final k f28705f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final k f28706g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final k f28707h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final k f28708i;
    public final a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f28709k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f28710l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final b5.m f28711m;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final i4.m f28712a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f28713b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f28714c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f28715d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f28716e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f28717f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public boolean f28718g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f28719h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public boolean f28720i;
        public boolean j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public long f28721k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public long f28722l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public boolean f28723m;

        public a(i4.m mVar) {
            this.f28712a = mVar;
        }
    }

    public h(i4.m mVar, z zVar) {
        super(mVar);
        this.f28702c = zVar;
        this.f28703d = new boolean[3];
        this.f28704e = new k(32);
        this.f28705f = new k(33);
        this.f28706g = new k(34);
        this.f28707h = new k(39);
        this.f28708i = new k(40);
        this.j = new a(mVar);
        this.f28711m = new b5.m();
    }

    /* JADX WARN: Code duplicated, block: B:156:0x032d  */
    /* JADX WARN: Code duplicated, block: B:159:0x0349  */
    /* JADX WARN: Code duplicated, block: B:162:0x0363  */
    /* JADX WARN: Code duplicated, block: B:164:0x0374  */
    /* JADX WARN: Code duplicated, block: B:169:0x038f  */
    /* JADX WARN: Code duplicated, block: B:172:0x0394  */
    /* JADX WARN: Code duplicated, block: B:174:0x039f  */
    /* JADX WARN: Code duplicated, block: B:175:0x03a1  */
    /* JADX WARN: Code duplicated, block: B:180:0x03ac  */
    /* JADX WARN: Code duplicated, block: B:185:0x03b5  */
    /* JADX WARN: Code duplicated, block: B:187:0x03b9  */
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
        byte[] bArr;
        int i10;
        int i11;
        float f10;
        k kVar;
        boolean zB;
        z zVar;
        b5.m mVar2;
        k kVar2;
        long j;
        int i12;
        boolean z10;
        boolean z11;
        while (mVar.a() > 0) {
            int i13 = mVar.f4524b;
            int i14 = mVar.f4525c;
            byte[] bArr2 = mVar.f4523a;
            this.f28709k += (long) mVar.a();
            int iA = mVar.a();
            i4.m mVar3 = this.f28644a;
            mVar3.i(iA, mVar);
            while (i13 < i14) {
                int iB = b5.k.b(bArr2, i13, i14, this.f28703d);
                if (iB == i14) {
                    e(i13, bArr2, i14);
                    return;
                }
                int i15 = iB + 3;
                int i16 = (bArr2[i15] & 126) >> 1;
                int i17 = iB - i13;
                if (i17 > 0) {
                    e(i13, bArr2, iB);
                }
                int i18 = i14 - iB;
                long j10 = this.f28709k - ((long) i18);
                int i19 = i17 < 0 ? -i17 : 0;
                long j11 = this.f28710l;
                boolean z12 = this.f28701b;
                a aVar = this.j;
                k kVar3 = this.f28704e;
                k kVar4 = this.f28705f;
                k kVar5 = this.f28706g;
                int i20 = i14;
                if (z12) {
                    if (aVar.j && aVar.f28718g) {
                        aVar.f28723m = aVar.f28714c;
                        aVar.j = false;
                    } else if (aVar.f28719h || aVar.f28718g) {
                        bArr = bArr2;
                        if (aVar.f28720i) {
                            long j12 = aVar.f28713b;
                            aVar.f28712a.g(aVar.f28722l, aVar.f28723m ? 1 : 0, (int) (j12 - aVar.f28721k), i18 + ((int) (j10 - j12)), null);
                        }
                        aVar.f28721k = aVar.f28713b;
                        aVar.f28722l = aVar.f28716e;
                        aVar.f28720i = true;
                        aVar.f28723m = aVar.f28714c;
                    }
                    bArr = bArr2;
                } else {
                    bArr = bArr2;
                    kVar3.b(i19);
                    kVar4.b(i19);
                    kVar5.b(i19);
                    if (kVar3.f28739c && kVar4.f28739c && kVar5.f28739c) {
                        int i21 = kVar3.f28741e;
                        byte[] bArr3 = new byte[kVar4.f28741e + i21 + kVar5.f28741e];
                        System.arraycopy(kVar3.f28740d, 0, bArr3, 0, i21);
                        System.arraycopy(kVar4.f28740d, 0, bArr3, kVar3.f28741e, kVar4.f28741e);
                        System.arraycopy(kVar5.f28740d, 0, bArr3, kVar3.f28741e + kVar4.f28741e, kVar5.f28741e);
                        b5.k.e(kVar4.f28741e, kVar4.f28740d);
                        byte[] bArr4 = kVar4.f28740d;
                        b5.l lVar = new b5.l(bArr4, bArr4.length);
                        lVar.l(44);
                        int iF = lVar.f(3);
                        lVar.l(1);
                        lVar.l(88);
                        lVar.l(8);
                        int i22 = 0;
                        for (int i23 = 0; i23 < iF; i23++) {
                            if (lVar.e()) {
                                i22 += 89;
                            }
                            if (lVar.e()) {
                                i22 += 8;
                            }
                        }
                        lVar.l(i22);
                        if (iF > 0) {
                            lVar.l((8 - iF) * 2);
                        }
                        lVar.g();
                        int iG = lVar.g();
                        if (iG == 3) {
                            i10 = 1;
                            lVar.l(1);
                        } else {
                            i10 = 1;
                        }
                        int iG2 = lVar.g();
                        int iG3 = lVar.g();
                        if (lVar.e()) {
                            int iG4 = lVar.g();
                            int iG5 = lVar.g();
                            int iG6 = lVar.g();
                            int iG7 = lVar.g();
                            iG2 -= (iG4 + iG5) * ((iG == i10 || iG == 2) ? 2 : 1);
                            iG3 -= (iG6 + iG7) * (iG == 1 ? 2 : 1);
                        }
                        int i24 = iG2;
                        int i25 = iG3;
                        lVar.g();
                        lVar.g();
                        int iG8 = lVar.g();
                        for (int i26 = lVar.e() ? 0 : iF; i26 <= iF; i26++) {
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
                            int i27 = 0;
                            while (i27 < 4) {
                                int i28 = 0;
                                while (i28 < 6) {
                                    if (lVar.e()) {
                                        int iMin = Math.min(64, 1 << ((i27 << 1) + 4));
                                        if (i27 > 1) {
                                            lVar.h();
                                        }
                                        for (int i29 = 0; i29 < iMin; i29++) {
                                            lVar.h();
                                        }
                                    } else {
                                        lVar.g();
                                    }
                                    i28 += i27 == 3 ? 3 : 1;
                                    iG8 = iG8;
                                }
                                i27++;
                                iG8 = iG8;
                            }
                        }
                        int i30 = iG8;
                        lVar.l(2);
                        if (lVar.e()) {
                            lVar.l(8);
                            lVar.g();
                            lVar.g();
                            i11 = 1;
                            lVar.l(1);
                        } else {
                            i11 = 1;
                        }
                        int iG9 = lVar.g();
                        int i31 = 0;
                        boolean zE = false;
                        int i32 = 0;
                        while (i31 < iG9) {
                            if (i31 != 0) {
                                zE = lVar.e();
                            }
                            if (zE) {
                                lVar.l(i11);
                                lVar.g();
                                int i33 = i32;
                                for (int i34 = 0; i34 <= i33; i34++) {
                                    if (lVar.e()) {
                                        lVar.l(1);
                                    }
                                }
                                i32 = i33;
                            } else {
                                int iG10 = lVar.g();
                                int iG11 = lVar.g();
                                int i35 = iG10 + iG11;
                                int i36 = 0;
                                while (i36 < iG10) {
                                    lVar.g();
                                    lVar.l(1);
                                    i36++;
                                    iG10 = iG10;
                                }
                                for (int i37 = 0; i37 < iG11; i37++) {
                                    lVar.g();
                                    lVar.l(1);
                                }
                                i32 = i35;
                            }
                            i31++;
                            iG9 = iG9;
                            i11 = 1;
                        }
                        if (lVar.e()) {
                            for (int i38 = 0; i38 < lVar.g(); i38++) {
                                lVar.l(i30 + 5);
                            }
                        }
                        lVar.l(2);
                        float f11 = 1.0f;
                        if (lVar.e() && lVar.e()) {
                            int iF2 = lVar.f(8);
                            if (iF2 == 255) {
                                int iF3 = lVar.f(16);
                                int iF4 = lVar.f(16);
                                if (iF3 != 0 && iF4 != 0) {
                                    f11 = iF3 / iF4;
                                }
                            } else if (iF2 < 17) {
                                f11 = b5.k.f4504b[iF2];
                            } else {
                                Log.w("H265Reader", "Unexpected aspect_ratio_idc value: " + iF2);
                                f10 = 1.0f;
                            }
                            f10 = f11;
                        } else {
                            f10 = 1.0f;
                        }
                        mVar3.h(MediaFormat.h(MimeTypes.VIDEO_H265, -1L, i24, i25, Collections.singletonList(bArr3), f10));
                        this.f28701b = true;
                    }
                    kVar = this.f28707h;
                    zB = kVar.b(i19);
                    zVar = this.f28702c;
                    mVar2 = this.f28711m;
                    if (zB) {
                        mVar2.u(b5.k.e(kVar.f28741e, kVar.f28740d), kVar.f28740d);
                        mVar2.x(5);
                        zVar.b(j11, mVar2);
                    }
                    kVar2 = this.f28708i;
                    if (kVar2.b(i19)) {
                        mVar2.u(b5.k.e(kVar2.f28741e, kVar2.f28740d), kVar2.f28740d);
                        mVar2.x(5);
                        zVar.b(j11, mVar2);
                    }
                    j = this.f28710l;
                    if (this.f28701b) {
                        aVar.f28718g = false;
                        aVar.f28719h = false;
                        aVar.f28716e = j;
                        aVar.f28715d = 0;
                        aVar.f28713b = j10;
                        i12 = i16;
                        if (i12 >= 32) {
                            if (aVar.j && aVar.f28720i) {
                                aVar.f28712a.g(aVar.f28722l, aVar.f28723m ? 1 : 0, (int) (j10 - aVar.f28721k), i18, null);
                                z10 = false;
                                aVar.f28720i = false;
                            } else {
                                z10 = false;
                            }
                            if (i12 <= 34) {
                                aVar.f28719h = !aVar.j;
                                aVar.j = true;
                            }
                        } else {
                            z10 = false;
                        }
                        if (i12 >= 16 || i12 > 21) {
                            z11 = false;
                        } else {
                            z11 = true;
                        }
                        aVar.f28714c = z11;
                        if (z11 || i12 <= 9) {
                            z10 = true;
                        }
                        aVar.f28717f = z10;
                    } else {
                        i12 = i16;
                        kVar3.d(i12);
                        kVar4.d(i12);
                        kVar5.d(i12);
                    }
                    kVar.d(i12);
                    kVar2.d(i12);
                    i14 = i20;
                    bArr2 = bArr;
                    i13 = i15;
                }
                kVar = this.f28707h;
                zB = kVar.b(i19);
                zVar = this.f28702c;
                mVar2 = this.f28711m;
                if (zB) {
                    mVar2.u(b5.k.e(kVar.f28741e, kVar.f28740d), kVar.f28740d);
                    mVar2.x(5);
                    zVar.b(j11, mVar2);
                }
                kVar2 = this.f28708i;
                if (kVar2.b(i19)) {
                    mVar2.u(b5.k.e(kVar2.f28741e, kVar2.f28740d), kVar2.f28740d);
                    mVar2.x(5);
                    zVar.b(j11, mVar2);
                }
                j = this.f28710l;
                if (this.f28701b) {
                    aVar.f28718g = false;
                    aVar.f28719h = false;
                    aVar.f28716e = j;
                    aVar.f28715d = 0;
                    aVar.f28713b = j10;
                    i12 = i16;
                    if (i12 >= 32) {
                        if (aVar.j) {
                            z10 = false;
                        } else {
                            z10 = false;
                        }
                        if (i12 <= 34) {
                            aVar.f28719h = !aVar.j;
                            aVar.j = true;
                        }
                    } else {
                        z10 = false;
                    }
                    if (i12 >= 16) {
                        z11 = false;
                    } else {
                        z11 = false;
                    }
                    aVar.f28714c = z11;
                    if (z11) {
                        z10 = true;
                    } else {
                        z10 = true;
                    }
                    aVar.f28717f = z10;
                } else {
                    i12 = i16;
                    kVar3.d(i12);
                    kVar4.d(i12);
                    kVar5.d(i12);
                }
                kVar.d(i12);
                kVar2.d(i12);
                i14 = i20;
                bArr2 = bArr;
                i13 = i15;
            }
        }
    }

    @Override // n4.e
    public final void b() {
    }

    @Override // n4.e
    public final void c(long j, boolean z10) {
        this.f28710l = j;
    }

    @Override // n4.e
    public final void d() {
        b5.k.a(this.f28703d);
        this.f28704e.c();
        this.f28705f.c();
        this.f28706g.c();
        this.f28707h.c();
        this.f28708i.c();
        a aVar = this.j;
        aVar.f28717f = false;
        aVar.f28718g = false;
        aVar.f28719h = false;
        aVar.f28720i = false;
        aVar.j = false;
        this.f28709k = 0L;
    }

    public final void e(int i10, byte[] bArr, int i11) {
        if (this.f28701b) {
            a aVar = this.j;
            if (aVar.f28717f) {
                int i12 = aVar.f28715d;
                int i13 = (i10 + 2) - i12;
                if (i13 < i11) {
                    aVar.f28718g = (bArr[i13] & 128) != 0;
                    aVar.f28717f = false;
                } else {
                    aVar.f28715d = (i11 - i10) + i12;
                }
            }
        } else {
            this.f28704e.a(i10, bArr, i11);
            this.f28705f.a(i10, bArr, i11);
            this.f28706g.a(i10, bArr, i11);
        }
        this.f28707h.a(i10, bArr, i11);
        this.f28708i.a(i10, bArr, i11);
    }
}
