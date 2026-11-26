package v5;

import com.google.android.exoplayer2.Format;
import d7.j0;
import java.util.Arrays;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class l implements j {

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final float[] f35160l = {1.0f, 1.0f, 1.0909091f, 0.90909094f, 1.4545455f, 1.2121212f, 1.0f};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final e0 f35161a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d7.x f35162b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean[] f35163c = new boolean[4];

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final a f35164d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final r f35165e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public b f35166f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f35167g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public String f35168h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public l5.w f35169i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f35170k;

    public static final class a {

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public static final byte[] f35171f = {0, 0, 1};

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f35172a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f35173b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f35174c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f35175d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public byte[] f35176e;

        public final void a(int i10, byte[] bArr, int i11) {
            if (this.f35172a) {
                int i12 = i11 - i10;
                byte[] bArr2 = this.f35176e;
                int length = bArr2.length;
                int i13 = this.f35174c + i12;
                if (length < i13) {
                    this.f35176e = Arrays.copyOf(bArr2, i13 * 2);
                }
                System.arraycopy(bArr, i10, this.f35176e, this.f35174c, i12);
                this.f35174c += i12;
            }
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final l5.w f35177a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f35178b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f35179c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f35180d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f35181e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f35182f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public long f35183g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public long f35184h;

        public b(l5.w wVar) {
            this.f35177a = wVar;
        }

        public final void a(int i10, byte[] bArr, int i11) {
            if (this.f35179c) {
                int i12 = this.f35182f;
                int i13 = (i10 + 1) - i12;
                if (i13 >= i11) {
                    this.f35182f = (i11 - i10) + i12;
                } else {
                    this.f35180d = ((bArr[i13] & 192) >> 6) == 0;
                    this.f35179c = false;
                }
            }
        }
    }

    public l(e0 e0Var) {
        this.f35161a = e0Var;
        a aVar = new a();
        aVar.f35176e = new byte[128];
        this.f35164d = aVar;
        this.f35170k = -9223372036854775807L;
        this.f35165e = new r(178);
        this.f35162b = new d7.x();
    }

    @Override // v5.j
    public final void b() {
        d7.t.a(this.f35163c);
        a aVar = this.f35164d;
        aVar.f35172a = false;
        aVar.f35174c = 0;
        aVar.f35173b = 0;
        b bVar = this.f35166f;
        if (bVar != null) {
            bVar.f35178b = false;
            bVar.f35179c = false;
            bVar.f35180d = false;
            bVar.f35181e = -1;
        }
        r rVar = this.f35165e;
        if (rVar != null) {
            rVar.c();
        }
        this.f35167g = 0L;
        this.f35170k = -9223372036854775807L;
    }

    /* JADX WARN: Code duplicated, block: B:97:0x022b  */
    /* JADX WARN: Multi-variable type inference failed */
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
        int i12;
        int i13;
        float f10;
        d7.a.e(this.f35166f);
        d7.a.e(this.f35169i);
        int i14 = xVar.f21582b;
        int i15 = xVar.f21583c;
        byte[] bArr = xVar.f21581a;
        this.f35167g += (long) xVar.a();
        this.f35169i.a(xVar.a(), xVar);
        while (true) {
            int iB = d7.t.b(bArr, i14, i15, this.f35163c);
            a aVar = this.f35164d;
            r rVar = this.f35165e;
            if (iB == i15) {
                if (!this.j) {
                    aVar.a(i14, bArr, i15);
                }
                this.f35166f.a(i14, bArr, i15);
                if (rVar != null) {
                    rVar.a(i14, bArr, i15);
                    return;
                }
                return;
            }
            int i16 = iB + 3;
            byte b10 = xVar.f21581a[i16];
            int i17 = b10 & 255;
            int i18 = iB - i14;
            if (this.j) {
                i10 = i15;
                i11 = i16;
            } else {
                if (i18 > 0) {
                    aVar.a(i14, bArr, iB);
                }
                int i19 = i18 < 0 ? -i18 : 0;
                int i20 = aVar.f35173b;
                if (i20 != 0) {
                    i10 = i15;
                    if (i20 == 1) {
                        i11 = i16;
                        i13 = 0;
                        if (i17 != 181) {
                            d7.p.f("H263Reader", "Unexpected start code value");
                            aVar.f35172a = false;
                            aVar.f35174c = 0;
                            aVar.f35173b = 0;
                        } else {
                            aVar.f35173b = 2;
                        }
                    } else if (i20 != 2) {
                        i11 = i16;
                        if (i20 != 3) {
                            if (i20 != 4) {
                                throw new IllegalStateException();
                            }
                            if (i17 == 179 || i17 == 181) {
                                aVar.f35174c -= i19;
                                aVar.f35172a = false;
                                l5.w wVar = this.f35169i;
                                int i21 = aVar.f35175d;
                                String str = this.f35168h;
                                str.getClass();
                                byte[] bArrCopyOf = Arrays.copyOf(aVar.f35176e, aVar.f35174c);
                                d7.w wVar2 = new d7.w(bArrCopyOf, bArrCopyOf.length);
                                wVar2.m(i21);
                                wVar2.m(4);
                                wVar2.k();
                                wVar2.l(8);
                                if (wVar2.e()) {
                                    wVar2.l(4);
                                    wVar2.l(3);
                                }
                                int iF = wVar2.f(4);
                                if (iF == 15) {
                                    int iF2 = wVar2.f(8);
                                    int iF3 = wVar2.f(8);
                                    if (iF3 == 0) {
                                        d7.p.f("H263Reader", "Invalid aspect ratio");
                                        f10 = 1.0f;
                                    } else {
                                        f10 = iF2 / iF3;
                                    }
                                } else if (iF < 7) {
                                    f10 = f35160l[iF];
                                } else {
                                    d7.p.f("H263Reader", "Invalid aspect ratio");
                                    f10 = 1.0f;
                                }
                                if (wVar2.e()) {
                                    wVar2.l(2);
                                    wVar2.l(1);
                                    if (wVar2.e()) {
                                        wVar2.l(15);
                                        wVar2.k();
                                        wVar2.l(15);
                                        wVar2.k();
                                        wVar2.l(15);
                                        wVar2.k();
                                        wVar2.l(3);
                                        wVar2.l(11);
                                        wVar2.k();
                                        wVar2.l(15);
                                        wVar2.k();
                                    }
                                }
                                if (wVar2.f(2) != 0) {
                                    d7.p.f("H263Reader", "Unhandled video object layer shape");
                                }
                                wVar2.k();
                                int iF4 = wVar2.f(16);
                                wVar2.k();
                                if (wVar2.e()) {
                                    if (iF4 == 0) {
                                        d7.p.f("H263Reader", "Invalid vop_increment_time_resolution");
                                    } else {
                                        int i22 = 0;
                                        for (int i23 = iF4 - 1; i23 > 0; i23 >>= 1) {
                                            i22++;
                                        }
                                        wVar2.l(i22);
                                    }
                                }
                                wVar2.k();
                                int iF5 = wVar2.f(13);
                                wVar2.k();
                                int iF6 = wVar2.f(13);
                                wVar2.k();
                                wVar2.k();
                                Format.b bVar = new Format.b();
                                bVar.f9439a = str;
                                bVar.f9448k = "video/mp4v-es";
                                bVar.f9453p = iF5;
                                bVar.f9454q = iF6;
                                bVar.f9457t = f10;
                                bVar.f9450m = Collections.singletonList(bArrCopyOf);
                                wVar.b(new Format(bVar));
                                this.j = true;
                            } else {
                                i13 = 0;
                            }
                        } else if ((b10 & 240) != 32) {
                            d7.p.f("H263Reader", "Unexpected start code value");
                            i13 = 0;
                            aVar.f35172a = false;
                            aVar.f35174c = 0;
                            aVar.f35173b = 0;
                        } else {
                            i13 = 0;
                            aVar.f35175d = aVar.f35174c;
                            aVar.f35173b = 4;
                        }
                    } else {
                        i11 = i16;
                        i13 = 0;
                        if (i17 > 31) {
                            d7.p.f("H263Reader", "Unexpected start code value");
                            aVar.f35172a = false;
                            aVar.f35174c = 0;
                            aVar.f35173b = 0;
                        } else {
                            aVar.f35173b = 3;
                        }
                    }
                } else {
                    i10 = i15;
                    i11 = i16;
                    i13 = 0;
                    if (i17 == 176) {
                        aVar.f35173b = 1;
                        aVar.f35172a = true;
                    }
                }
                aVar.a(i13, a.f35171f, 3);
            }
            this.f35166f.a(i14, bArr, iB);
            if (rVar != null) {
                if (i18 > 0) {
                    rVar.a(i14, bArr, iB);
                    i12 = 0;
                } else {
                    i12 = -i18;
                }
                if (rVar.b(i12)) {
                    int iD = d7.t.d(rVar.f35296e, rVar.f35295d);
                    int i24 = j0.f21513a;
                    byte[] bArr2 = rVar.f35295d;
                    d7.x xVar2 = this.f35162b;
                    xVar2.y(iD, bArr2);
                    this.f35161a.a(this.f35170k, xVar2);
                }
                if (i17 == 178) {
                    if (xVar.f21581a[iB + 2] == 1) {
                        rVar.d(i17);
                    }
                }
            }
            int i25 = i10 - iB;
            long j = this.f35167g - ((long) i25);
            b bVar2 = this.f35166f;
            boolean z10 = this.j;
            if (bVar2.f35181e == 182 && z10 && bVar2.f35178b) {
                long j10 = bVar2.f35184h;
                if (j10 != -9223372036854775807L) {
                    bVar2.f35177a.d(j10, bVar2.f35180d ? 1 : 0, (int) (j - bVar2.f35183g), i25, null);
                }
            }
            if (bVar2.f35181e != 179) {
                bVar2.f35183g = j;
            }
            b bVar3 = this.f35166f;
            long j11 = this.f35170k;
            bVar3.f35181e = i17;
            bVar3.f35180d = false;
            bVar3.f35178b = i17 == 182 || i17 == 179;
            bVar3.f35179c = i17 == 182;
            bVar3.f35182f = 0;
            bVar3.f35184h = j11;
            i15 = i10;
            i14 = i11;
        }
    }

    @Override // v5.j
    public final void d(l5.j jVar, d0.c cVar) {
        cVar.a();
        cVar.b();
        this.f35168h = cVar.f35087e;
        cVar.b();
        l5.w wVarB = jVar.b(cVar.f35086d, 2);
        this.f35169i = wVarB;
        this.f35166f = new b(wVarB);
        this.f35161a.b(jVar, cVar);
    }

    @Override // v5.j
    public final void e() {
    }

    @Override // v5.j
    public final void f(int i10, long j) {
        if (j != -9223372036854775807L) {
            this.f35170k = j;
        }
    }
}
