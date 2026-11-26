package n4;

import android.util.Pair;
import com.google.android.exoplayer.MediaFormat;
import java.util.Arrays;
import java.util.Collections;

/* JADX INFO: loaded from: classes.dex */
public final class f extends e {

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public static final double[] f28645m = {23.976023976023978d, 24.0d, 25.0d, 29.97002997002997d, 30.0d, 50.0d, 59.94005994005994d, 60.0d};

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f28646b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public long f28647c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean[] f28648d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final a f28649e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f28650f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f28651g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public long f28652h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f28653i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f28654k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f28655l;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f28656a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f28657b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f28658c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public byte[] f28659d;

        public final void a(int i10, byte[] bArr, int i11) {
            if (this.f28656a) {
                int i12 = i11 - i10;
                byte[] bArr2 = this.f28659d;
                int length = bArr2.length;
                int i13 = this.f28657b + i12;
                if (length < i13) {
                    this.f28659d = Arrays.copyOf(bArr2, i13 * 2);
                }
                System.arraycopy(bArr, i10, this.f28659d, this.f28657b, i12);
                this.f28657b += i12;
            }
        }
    }

    public f(i4.m mVar) {
        super(mVar);
        this.f28648d = new boolean[4];
        a aVar = new a();
        aVar.f28659d = new byte[128];
        this.f28649e = aVar;
    }

    /* JADX WARN: Code duplicated, block: B:44:0x00f4  */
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
    @Override // n4.e
    public final void a(b5.m mVar) {
        a aVar;
        boolean z10;
        float f10;
        int i10;
        float f11;
        int i11;
        long j;
        if (mVar.a() > 0) {
            int i12 = mVar.f4524b;
            int i13 = mVar.f4525c;
            byte[] bArr = mVar.f4523a;
            this.f28651g += (long) mVar.a();
            int iA = mVar.a();
            i4.m mVar2 = this.f28644a;
            mVar2.i(iA, mVar);
            int i14 = i12;
            while (true) {
                int iB = b5.k.b(bArr, i12, i13, this.f28648d);
                aVar = this.f28649e;
                if (iB == i13) {
                    break;
                }
                int i15 = iB + 3;
                boolean z11 = mVar.f4523a[i15] & 255;
                if (!this.f28646b) {
                    int i16 = iB - i14;
                    if (i16 > 0) {
                        aVar.a(i14, bArr, iB);
                    }
                    int i17 = i16 < 0 ? -i16 : 0;
                    if (aVar.f28656a) {
                        if (aVar.f28658c == 0 && z11 == 181) {
                            aVar.f28658c = aVar.f28657b;
                        } else {
                            int i18 = aVar.f28657b - i17;
                            aVar.f28657b = i18;
                            aVar.f28656a = false;
                            byte[] bArrCopyOf = Arrays.copyOf(aVar.f28659d, i18);
                            int i19 = bArrCopyOf[4] & 255;
                            byte b10 = bArrCopyOf[5];
                            int i20 = (i19 << 4) | ((b10 & 255) >> 4);
                            int i21 = ((b10 & 15) << 8) | (bArrCopyOf[6] & 255);
                            int i22 = (bArrCopyOf[7] & 240) >> 4;
                            if (i22 == 2) {
                                f10 = i21 * 4;
                                i10 = i20 * 3;
                            } else if (i22 != 3) {
                                if (i22 != 4) {
                                    f11 = 1.0f;
                                } else {
                                    f10 = i21 * 121;
                                    i10 = i20 * 100;
                                }
                                MediaFormat mediaFormatH = MediaFormat.h("video/mpeg2", -1L, i20, i21, Collections.singletonList(bArrCopyOf), f11);
                                i11 = (bArrCopyOf[7] & 15) - 1;
                                if (i11 >= 0 || i11 >= 8) {
                                    j = 0;
                                } else {
                                    double d10 = f28645m[i11];
                                    byte b11 = bArrCopyOf[aVar.f28658c + 9];
                                    int i23 = (b11 & 96) >> 5;
                                    int i24 = b11 & 31;
                                    if (i23 != i24) {
                                        d10 = ((((double) i23) + 1.0d) / ((double) (i24 + 1))) * d10;
                                    }
                                    j = (long) (1000000.0d / d10);
                                }
                                Pair pairCreate = Pair.create(mediaFormatH, Long.valueOf(j));
                                mVar2.h((MediaFormat) pairCreate.first);
                                this.f28647c = ((Long) pairCreate.second).longValue();
                                this.f28646b = true;
                            } else {
                                f10 = i21 * 16;
                                i10 = i20 * 9;
                            }
                            f11 = f10 / i10;
                            MediaFormat mediaFormatH2 = MediaFormat.h("video/mpeg2", -1L, i20, i21, Collections.singletonList(bArrCopyOf), f11);
                            i11 = (bArrCopyOf[7] & 15) - 1;
                            if (i11 >= 0) {
                                j = 0;
                            } else {
                                j = 0;
                            }
                            Pair pairCreate2 = Pair.create(mediaFormatH2, Long.valueOf(j));
                            mVar2.h((MediaFormat) pairCreate2.first);
                            this.f28647c = ((Long) pairCreate2.second).longValue();
                            this.f28646b = true;
                        }
                    } else if (z11 == 179) {
                        aVar.f28656a = true;
                    }
                }
                if (this.f28646b && (z11 == 184 || z11 == 0)) {
                    int i25 = i13 - iB;
                    if (this.f28650f) {
                        this.f28644a.g(this.f28655l, this.j ? 1 : 0, ((int) (this.f28651g - this.f28654k)) - i25, i25, null);
                        z10 = false;
                        this.j = false;
                    } else {
                        z10 = false;
                    }
                    if (z11 == 184) {
                        this.f28650f = z10;
                        this.j = true;
                    } else {
                        this.f28655l = this.f28653i ? this.f28652h : this.f28655l + this.f28647c;
                        this.f28654k = this.f28651g - ((long) i25);
                        this.f28653i = false;
                        this.f28650f = true;
                    }
                }
                i14 = iB;
                i12 = i15;
            }
            if (this.f28646b) {
                return;
            }
            aVar.a(i14, bArr, i13);
        }
    }

    @Override // n4.e
    public final void b() {
    }

    @Override // n4.e
    public final void c(long j, boolean z10) {
        boolean z11 = j != -1;
        this.f28653i = z11;
        if (z11) {
            this.f28652h = j;
        }
    }

    @Override // n4.e
    public final void d() {
        b5.k.a(this.f28648d);
        a aVar = this.f28649e;
        aVar.f28656a = false;
        aVar.f28657b = 0;
        aVar.f28658c = 0;
        this.f28653i = false;
        this.f28650f = false;
        this.f28651g = 0L;
    }
}
