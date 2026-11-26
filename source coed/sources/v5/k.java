package v5;

import android.util.Pair;
import com.google.android.exoplayer2.Format;
import d7.j0;
import java.util.Arrays;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class k implements j {

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public static final double[] f35139q = {23.976023976023978d, 24.0d, 25.0d, 29.97002997002997d, 30.0d, 50.0d, 59.94005994005994d, 60.0d};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public String f35140a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public l5.w f35141b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final e0 f35142c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final d7.x f35143d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final r f35144e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final boolean[] f35145f = new boolean[4];

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final a f35146g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f35147h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f35148i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f35149k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f35150l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f35151m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f35152n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public boolean f35153o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f35154p;

    public static final class a {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final byte[] f35155e = {0, 0, 1};

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f35156a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f35157b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f35158c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public byte[] f35159d;

        public final void a(int i10, byte[] bArr, int i11) {
            if (this.f35156a) {
                int i12 = i11 - i10;
                byte[] bArr2 = this.f35159d;
                int length = bArr2.length;
                int i13 = this.f35157b + i12;
                if (length < i13) {
                    this.f35159d = Arrays.copyOf(bArr2, i13 * 2);
                }
                System.arraycopy(bArr, i10, this.f35159d, this.f35157b, i12);
                this.f35157b += i12;
            }
        }
    }

    public k(e0 e0Var) {
        this.f35142c = e0Var;
        a aVar = new a();
        aVar.f35159d = new byte[128];
        this.f35146g = aVar;
        if (e0Var != null) {
            this.f35144e = new r(178);
            this.f35143d = new d7.x();
        } else {
            this.f35144e = null;
            this.f35143d = null;
        }
        this.f35150l = -9223372036854775807L;
        this.f35152n = -9223372036854775807L;
    }

    @Override // v5.j
    public final void b() {
        d7.t.a(this.f35145f);
        a aVar = this.f35146g;
        aVar.f35156a = false;
        aVar.f35157b = 0;
        aVar.f35158c = 0;
        r rVar = this.f35144e;
        if (rVar != null) {
            rVar.c();
        }
        this.f35147h = 0L;
        this.f35148i = false;
        this.f35150l = -9223372036854775807L;
        this.f35152n = -9223372036854775807L;
    }

    /* JADX WARN: Code duplicated, block: B:45:0x0116  */
    /* JADX WARN: Code duplicated, block: B:64:0x0183  */
    /* JADX WARN: Code duplicated, block: B:79:0x01bb  */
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
        a aVar;
        r rVar;
        int i10;
        boolean z10;
        int i11;
        float f10;
        int i12;
        float f11;
        int i13;
        long j;
        d7.a.e(this.f35141b);
        int i14 = xVar.f21582b;
        int i15 = xVar.f21583c;
        byte[] bArr = xVar.f21581a;
        this.f35147h += (long) xVar.a();
        this.f35141b.a(xVar.a(), xVar);
        while (true) {
            int iB = d7.t.b(bArr, i14, i15, this.f35145f);
            aVar = this.f35146g;
            rVar = this.f35144e;
            if (iB == i15) {
                break;
            }
            int i16 = iB + 3;
            int i17 = xVar.f21581a[i16] & 255;
            int i18 = iB - i14;
            if (this.j) {
                i10 = i15;
            } else {
                if (i18 > 0) {
                    aVar.a(i14, bArr, iB);
                }
                int i19 = i18 < 0 ? -i18 : 0;
                if (aVar.f35156a) {
                    int i20 = aVar.f35157b - i19;
                    aVar.f35157b = i20;
                    if (aVar.f35158c == 0 && i17 == 181) {
                        aVar.f35158c = i20;
                        i10 = i15;
                    } else {
                        aVar.f35156a = false;
                        String str = this.f35140a;
                        str.getClass();
                        byte[] bArrCopyOf = Arrays.copyOf(aVar.f35159d, aVar.f35157b);
                        int i21 = bArrCopyOf[4] & 255;
                        byte b10 = bArrCopyOf[5];
                        i10 = i15;
                        int i22 = ((b10 & 255) >> 4) | (i21 << 4);
                        int i23 = (bArrCopyOf[6] & 255) | ((b10 & 15) << 8);
                        int i24 = (bArrCopyOf[7] & 240) >> 4;
                        if (i24 == 2) {
                            f10 = i23 * 4;
                            i12 = i22 * 3;
                        } else if (i24 != 3) {
                            if (i24 != 4) {
                                f11 = 1.0f;
                            } else {
                                f10 = i23 * 121;
                                i12 = i22 * 100;
                            }
                            Format.b bVar = new Format.b();
                            bVar.f9439a = str;
                            bVar.f9448k = "video/mpeg2";
                            bVar.f9453p = i22;
                            bVar.f9454q = i23;
                            bVar.f9457t = f11;
                            bVar.f9450m = Collections.singletonList(bArrCopyOf);
                            Format format = new Format(bVar);
                            i13 = (bArrCopyOf[7] & 15) - 1;
                            if (i13 >= 0 || i13 >= 8) {
                                j = 0;
                            } else {
                                double d10 = f35139q[i13];
                                byte b11 = bArrCopyOf[aVar.f35158c + 9];
                                int i25 = (b11 & 96) >> 5;
                                int i26 = b11 & 31;
                                if (i25 != i26) {
                                    d10 = ((((double) i25) + 1.0d) / ((double) (i26 + 1))) * d10;
                                }
                                j = (long) (1000000.0d / d10);
                            }
                            Pair pairCreate = Pair.create(format, Long.valueOf(j));
                            this.f35141b.b((Format) pairCreate.first);
                            this.f35149k = ((Long) pairCreate.second).longValue();
                            this.j = true;
                        } else {
                            f10 = i23 * 16;
                            i12 = i22 * 9;
                        }
                        f11 = f10 / i12;
                        Format.b bVar2 = new Format.b();
                        bVar2.f9439a = str;
                        bVar2.f9448k = "video/mpeg2";
                        bVar2.f9453p = i22;
                        bVar2.f9454q = i23;
                        bVar2.f9457t = f11;
                        bVar2.f9450m = Collections.singletonList(bArrCopyOf);
                        Format format2 = new Format(bVar2);
                        i13 = (bArrCopyOf[7] & 15) - 1;
                        if (i13 >= 0) {
                            j = 0;
                        } else {
                            j = 0;
                        }
                        Pair pairCreate2 = Pair.create(format2, Long.valueOf(j));
                        this.f35141b.b((Format) pairCreate2.first);
                        this.f35149k = ((Long) pairCreate2.second).longValue();
                        this.j = true;
                    }
                } else {
                    i10 = i15;
                    if (i17 == 179) {
                        aVar.f35156a = true;
                    }
                }
                aVar.a(0, a.f35155e, 3);
            }
            if (rVar == null) {
                z10 = true;
            } else {
                if (i18 > 0) {
                    rVar.a(i14, bArr, iB);
                    i11 = 0;
                } else {
                    i11 = -i18;
                }
                if (rVar.b(i11)) {
                    int iD = d7.t.d(rVar.f35296e, rVar.f35295d);
                    int i27 = j0.f21513a;
                    byte[] bArr2 = rVar.f35295d;
                    d7.x xVar2 = this.f35143d;
                    xVar2.y(iD, bArr2);
                    this.f35142c.a(this.f35152n, xVar2);
                }
                if (i17 == 178) {
                    z10 = true;
                    if (xVar.f21581a[iB + 2] == 1) {
                        rVar.d(i17);
                    }
                } else {
                    z10 = true;
                }
            }
            if (i17 == 0 || i17 == 179) {
                int i28 = i10 - iB;
                if (this.f35154p && this.j) {
                    long j10 = this.f35152n;
                    if (j10 != -9223372036854775807L) {
                        this.f35141b.d(j10, this.f35153o ? 1 : 0, ((int) (this.f35147h - this.f35151m)) - i28, i28, null);
                    }
                }
                if (!this.f35148i || this.f35154p) {
                    this.f35151m = this.f35147h - ((long) i28);
                    long j11 = this.f35150l;
                    if (j11 == -9223372036854775807) {
                        long j12 = this.f35152n;
                        j11 = j12 != -9223372036854775807 ? j12 + this.f35149k : -9223372036854775807L;
                    }
                    this.f35152n = j11;
                    this.f35153o = false;
                    this.f35150l = -9223372036854775807L;
                    this.f35148i = true;
                }
                this.f35154p = i17 == 0;
            } else if (i17 == 184) {
                this.f35153o = z10;
            }
            i14 = i16;
            i15 = i10;
        }
        if (!this.j) {
            aVar.a(i14, bArr, i15);
        }
        if (rVar != null) {
            rVar.a(i14, bArr, i15);
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        this.f35140a = cVar.f35087e;
        cVar.b();
        this.f35141b = jVar.b(cVar.f35086d, 2);
        e0 e0Var = this.f35142c;
        if (e0Var != null) {
            e0Var.b(jVar, cVar);
        }
    }

    @Override // v5.j
    public final void e() {
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        this.f35150l = j;
    }
}
