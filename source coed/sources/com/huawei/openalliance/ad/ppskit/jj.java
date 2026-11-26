package com.huawei.openalliance.ad.ppskit;

import android.graphics.Bitmap;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import java.io.Closeable;
import java.io.InputStream;

/* JADX INFO: loaded from: classes3.dex */
public class jj {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f16366c = 4096;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final int f16367d = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f16368e = 1;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f16369f = 2;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final int f16370g = 3;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final int f16371h = 44;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final int f16372i = 33;
    private static final int j = 249;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final long f16373k = 62914560;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static final String f16374l = "jj";
    private byte[] A;
    private int B;
    private int F;
    private int G;
    private int H;
    private int I;
    private int[] L;
    private int M;
    private Bitmap O;
    private int[] P;
    private int R;
    private int S;
    private int T;
    private int U;
    private int V;
    private int W;
    private int X;
    private int Y;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f16375a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f16377b;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private final int f16378m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private InputStream f16379n;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private boolean f16385t;
    private boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private boolean f16386v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private short[] f16387w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private byte[] f16388x;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private byte[] f16390z;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private final Object f16380o = new Object();

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private final Object f16381p = new Object();

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private boolean f16382q = false;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private boolean f16383r = false;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private boolean f16384s = false;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private byte[] f16389y = new byte[512];
    private int C = 100;
    private int D = 0;
    private int E = 0;
    private int[] J = null;
    private int[] K = null;
    private int N = 0;
    private int Q = 0;
    private int Z = 0;

    /* JADX INFO: renamed from: aa, reason: collision with root package name */
    private int[] f16376aa = null;

    public jj(InputStream inputStream, int i10) {
        this.f16379n = inputStream;
        this.f16378m = i10;
        c();
    }

    private Bitmap a(int[] iArr, int i10, int i11, Bitmap bitmap) {
        if (bitmap == null) {
            Bitmap.Config config = com.huawei.openalliance.ad.ppskit.utils.ay.b() > f16373k ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565;
            if (lw.a()) {
                lw.a(f16374l, "create image with config %s", config);
            }
            bitmap = Bitmap.createBitmap(i10, i11, config);
        }
        Bitmap bitmap2 = bitmap;
        bitmap2.setPixels(iArr, 0, i10, 0, 0, i10, i11);
        return bitmap2;
    }

    private void a(boolean z10) {
        synchronized (this.f16381p) {
            this.f16383r = z10;
        }
    }

    private int[] a(int i10) {
        int i11;
        int[] iArr = new int[256];
        int i12 = i10 * 3;
        byte[] bArr = new byte[i12];
        try {
            i11 = this.f16379n.read(bArr);
        } catch (Exception unused) {
            lw.c(f16374l, "read color table fail");
            i11 = 0;
        }
        if (i11 < i12) {
            this.E = 1;
        } else {
            int i13 = 0;
            for (int i14 = 0; i14 < i10; i14++) {
                int i15 = bArr[i13] & 255;
                int i16 = i13 + 2;
                int i17 = bArr[i13 + 1] & 255;
                i13 += 3;
                iArr[i14] = (i17 << 8) | (i15 << 16) | (-16777216) | (bArr[i16] & 255);
            }
        }
        return iArr;
    }

    private void b(int i10) {
        byte[] bArr = this.A;
        if (bArr == null || bArr.length < i10) {
            this.A = new byte[i10];
        }
        if (this.f16387w == null) {
            this.f16387w = new short[4096];
        }
        if (this.f16388x == null) {
            this.f16388x = new byte[4096];
        }
        if (this.f16390z == null) {
            this.f16390z = new byte[4097];
        }
    }

    private void c() {
        if (this.f16379n == null) {
            a(true);
            return;
        }
        d();
        if (h()) {
            a(true);
            b();
        }
    }

    private void d() {
        StringBuffer stringBuffer = new StringBuffer();
        for (int i10 = 0; i10 < 6; i10++) {
            stringBuffer.append((char) e());
        }
        if (!stringBuffer.toString().startsWith("GIF")) {
            this.E = 1;
            return;
        }
        f();
        if (!this.f16385t || h()) {
            return;
        }
        int[] iArrA = a(this.F);
        this.J = iArrA;
        this.I = iArrA[this.H];
    }

    private int e() {
        try {
            return this.f16379n.read();
        } catch (Exception unused) {
            this.E = 1;
            return 0;
        }
    }

    private void f() {
        this.f16375a = g();
        this.f16377b = g();
        int iE = e();
        this.f16385t = (iE & 128) != 0;
        this.F = (int) Math.pow(2.0d, (iE & 7) + 1);
        this.H = e();
        e();
    }

    private int g() {
        return e() | (e() << 8);
    }

    private boolean h() {
        return this.E != 0;
    }

    private jl i() {
        jl jlVar = null;
        try {
            int iJ = j();
            if (h()) {
                return null;
            }
            k();
            m();
            if (h()) {
                return null;
            }
            n();
            if (h()) {
                return null;
            }
            Bitmap bitmap = this.O;
            if (bitmap != null) {
                int i10 = this.Q + 1;
                this.Q = i10;
                jlVar = new jl(i10, bitmap, this.C);
            }
            if (this.f16384s) {
                this.L[this.M] = iJ;
            }
            p();
            return jlVar;
        } catch (OutOfMemoryError unused) {
            this.E = 1;
            lw.c(f16374l, "run out of memory");
            o();
            return jlVar;
        } catch (Throwable unused2) {
            this.E = 1;
            lw.c(f16374l, "set pixel error");
            return jlVar;
        }
    }

    private int j() {
        int[] iArr;
        this.R = g();
        this.S = g();
        this.T = g();
        this.U = g();
        int iE = e();
        int i10 = 0;
        this.u = (iE & 128) != 0;
        this.f16386v = (iE & 64) != 0;
        int iPow = (int) Math.pow(2.0d, (iE & 7) + 1);
        this.G = iPow;
        if (this.u) {
            int[] iArrA = a(iPow);
            this.K = iArrA;
            this.L = iArrA;
        } else {
            this.L = this.J;
            if (this.H == this.M) {
                this.I = 0;
            }
        }
        if (this.f16384s && (iArr = this.L) != null && iArr.length > 0) {
            int length = iArr.length;
            int i11 = this.M;
            if (length > i11) {
                int i12 = iArr[i11];
                iArr[i11] = 0;
                i10 = i12;
            }
        }
        if (this.L == null) {
            this.E = 1;
        }
        return i10;
    }

    /* JADX WARN: Code duplicated, block: B:30:0x00a2  */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:30:0x00a2 -> B:26:0x009a). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    private void k() {
        /*
            Method dump skipped, instruction units count: 276
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.huawei.openalliance.ad.ppskit.jj.k():void");
    }

    private void l() {
        e();
        int iE = e();
        int i10 = (iE & 28) >> 2;
        this.D = i10;
        if (i10 == 0) {
            this.D = 1;
        }
        this.f16384s = (iE & 1) != 0;
        int iG = g() * 10;
        this.C = iG;
        int i11 = this.f16378m;
        if (i11 > iG) {
            this.C = i11;
        }
        this.M = e();
        e();
    }

    private void m() {
        do {
            q();
            if (this.Z <= 0) {
                return;
            }
        } while (!h());
    }

    private void n() {
        int i10;
        try {
            r();
            int i11 = 0;
            int i12 = 0;
            int i13 = 8;
            int i14 = 1;
            while (true) {
                int i15 = this.U;
                if (i11 >= i15) {
                    this.O = a(this.f16376aa, this.f16375a, this.f16377b, this.O);
                    return;
                }
                if (this.f16386v) {
                    if (i12 >= i15) {
                        i14++;
                        if (i14 == 2) {
                            i12 = 4;
                        } else if (i14 == 3) {
                            i12 = 2;
                            i13 = 4;
                        } else if (i14 == 4) {
                            i12 = 1;
                            i13 = 2;
                        }
                    }
                    i10 = i12 + i13;
                } else {
                    i10 = i12;
                    i12 = i11;
                }
                int i16 = i12 + this.S;
                if (i16 < this.f16377b) {
                    int i17 = this.f16375a;
                    int i18 = i16 * i17;
                    int i19 = this.R + i18;
                    int i20 = this.T;
                    int i21 = i19 + i20;
                    if (i18 + i17 < i21) {
                        i21 = i18 + i17;
                    }
                    int i22 = i20 * i11;
                    while (i19 < i21) {
                        int i23 = i22 + 1;
                        int i24 = this.L[this.A[i22] & 255];
                        if (i24 != 0) {
                            this.f16376aa[i19] = i24;
                        }
                        i19++;
                        i22 = i23;
                    }
                }
                i11++;
                i12 = i10;
            }
        } catch (Throwable unused) {
            this.E = 1;
            lw.c(f16374l, "set pixel error");
        }
    }

    private void o() {
        this.E = 3;
    }

    private void p() {
        this.N = this.D;
        this.V = this.R;
        this.W = this.S;
        this.X = this.T;
        this.Y = this.U;
        this.B = this.I;
        this.P = this.f16376aa;
        this.f16384s = false;
        this.D = 0;
        this.K = null;
        this.C = this.f16378m;
    }

    private int q() {
        int i10;
        int iE = e();
        this.Z = iE;
        int i11 = 0;
        if (iE > 0) {
            while (true) {
                try {
                    int i12 = this.Z;
                    if (i11 >= i12 || (i10 = this.f16379n.read(this.f16389y, i11, i12 - i11)) == -1) {
                        break;
                    }
                    i11 += i10;
                } catch (Throwable th2) {
                    androidx.appcompat.widget.q.e("read block:", f16374l, th2);
                }
            }
            if (i11 < this.Z) {
                this.E = 1;
            }
        }
        return i11;
    }

    private void r() {
        if (this.f16376aa == null) {
            this.f16376aa = new int[this.f16375a * this.f16377b];
        }
        int i10 = this.N;
        if (i10 > 0) {
            if (3 == i10) {
                this.P = null;
            }
            int[] iArr = this.P;
            if (iArr != null) {
                this.f16376aa = iArr;
                if (2 == i10) {
                    int i11 = !this.f16384s ? this.B : 0;
                    for (int i12 = 0; i12 < this.Y; i12++) {
                        int i13 = ((this.W + i12) * this.f16375a) + this.V;
                        int i14 = this.X + i13;
                        while (i13 < i14) {
                            this.f16376aa[i13] = i11;
                            i13++;
                        }
                    }
                }
            }
        }
    }

    private boolean s() {
        boolean z10;
        synchronized (this.f16381p) {
            z10 = this.f16383r;
        }
        return z10;
    }

    private boolean t() {
        boolean z10;
        synchronized (this.f16380o) {
            z10 = this.f16382q;
        }
        return z10;
    }

    public jl a() {
        if (t()) {
            a(true);
            return null;
        }
        while (!s()) {
            if (h()) {
                a(true);
                break;
            }
            int iE = e();
            if (iE != 0) {
                if (iE != 33) {
                    if (iE == 44) {
                        jl jlVarI = i();
                        if (jlVarI != null) {
                            return jlVarI;
                        }
                    } else if (iE != 59) {
                        this.E = 1;
                    } else {
                        a(true);
                    }
                } else if (j == e()) {
                    l();
                } else {
                    m();
                }
            }
        }
        if (s()) {
            b();
        }
        return null;
    }

    public void b() {
        synchronized (this.f16380o) {
            try {
                if (!this.f16382q) {
                    this.f16382q = true;
                    dd.a((Closeable) this.f16379n);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
