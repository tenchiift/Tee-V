package com.huawei.hms.ads;

import android.graphics.Bitmap;
import java.io.Closeable;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes3.dex */
public class ds {
    private static final int B = 1;
    private static final int C = 2;
    private static final int D = 33;
    private static final int F = 44;
    private static final int I = 4096;
    private static final int L = 249;
    private static final int S = 3;
    private static final int Z = 0;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final long f12710a = 62914560;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f12711b = "ds";
    public int Code;
    private int[] E;
    private int G;
    private Bitmap J;
    private int[] K;
    private int N;
    private int O;
    private int P;
    private int Q;
    private int R;
    private int T;
    private int U;
    public int V;
    private int W;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final int f12712c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private InputStream f12713d;
    private boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private boolean f12719k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private boolean f12720l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private short[] f12721m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private byte[] f12722n;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private byte[] f12724p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private byte[] f12725q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private int f12726r;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    private int f12729v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    private int f12730w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    private int f12731x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    private int f12732y;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private final Object f12714e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private final Object f12715f = new Object();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private boolean f12716g = false;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private boolean f12717h = false;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private boolean f12718i = false;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private byte[] f12723o = new byte[512];

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private int f12727s = 100;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private int f12728t = 0;
    private int u = 0;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    private int[] f12733z = null;
    private int[] A = null;
    private int H = 0;
    private int M = 0;
    private int X = 0;
    private int[] Y = null;

    public ds(InputStream inputStream, int i10) {
        this.f12713d = inputStream;
        this.f12712c = i10;
        Z();
    }

    private void B() {
        StringBuffer stringBuffer = new StringBuffer();
        for (int i10 = 0; i10 < 6; i10++) {
            stringBuffer.append((char) C());
        }
        if (!stringBuffer.toString().startsWith("GIF")) {
            this.u = 1;
            return;
        }
        S();
        if (!this.j || D()) {
            return;
        }
        int[] iArrCode = Code(this.f12729v);
        this.f12733z = iArrCode;
        this.f12732y = iArrCode[this.f12731x];
    }

    private int C() {
        try {
            return this.f12713d.read();
        } catch (Exception unused) {
            this.u = 1;
            return 0;
        }
    }

    private Bitmap Code(int[] iArr, int i10, int i11, Bitmap bitmap) {
        if (bitmap == null) {
            Bitmap.Config config = com.huawei.openalliance.ad.utils.w.V() > f12710a ? Bitmap.Config.ARGB_8888 : Bitmap.Config.RGB_565;
            if (ex.Code()) {
                ex.Code(f12711b, "create image with config %s", config);
            }
            bitmap = Bitmap.createBitmap(i10, i11, config);
        }
        Bitmap bitmap2 = bitmap;
        bitmap2.setPixels(iArr, 0, i10, 0, 0, i10, i11);
        return bitmap2;
    }

    private void Code(boolean z10) {
        synchronized (this.f12715f) {
            this.f12717h = z10;
        }
    }

    private int[] Code(int i10) {
        int i11;
        int[] iArr = new int[256];
        int i12 = i10 * 3;
        byte[] bArr = new byte[i12];
        try {
            i11 = this.f12713d.read(bArr);
        } catch (Exception unused) {
            ex.I(f12711b, "read color table fail");
            i11 = 0;
        }
        if (i11 < i12) {
            this.u = 1;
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

    private boolean D() {
        return this.u != 0;
    }

    private int F() {
        return C() | (C() << 8);
    }

    private du L() {
        du duVar = null;
        try {
            int iA = a();
            if (D()) {
                return null;
            }
            b();
            d();
            if (D()) {
                return null;
            }
            e();
            if (D()) {
                return null;
            }
            Bitmap bitmap = this.J;
            if (bitmap != null) {
                int i10 = this.M + 1;
                this.M = i10;
                duVar = new du(i10, bitmap, this.f12727s);
            }
            if (this.f12718i) {
                this.E[this.G] = iA;
            }
            g();
            return duVar;
        } catch (Exception | StackOverflowError unused) {
            this.u = 1;
            ex.I(f12711b, "read image error");
            return duVar;
        } catch (OutOfMemoryError unused2) {
            this.u = 1;
            ex.I(f12711b, "run out of memory");
            f();
            return duVar;
        }
    }

    private void S() {
        this.Code = F();
        this.V = F();
        int iC = C();
        this.j = (iC & 128) != 0;
        this.f12729v = (int) Math.pow(2.0d, (iC & 7) + 1);
        this.f12731x = C();
        C();
    }

    private void V(int i10) {
        byte[] bArr = this.f12725q;
        if (bArr == null || bArr.length < i10) {
            this.f12725q = new byte[i10];
        }
        if (this.f12721m == null) {
            this.f12721m = new short[4096];
        }
        if (this.f12722n == null) {
            this.f12722n = new byte[4096];
        }
        if (this.f12724p == null) {
            this.f12724p = new byte[4097];
        }
    }

    private void Z() {
        if (this.f12713d == null) {
            Code(true);
            return;
        }
        B();
        if (D()) {
            Code(true);
            V();
        }
    }

    private int a() {
        int[] iArr;
        this.N = F();
        this.O = F();
        this.P = F();
        this.Q = F();
        int iC = C();
        int i10 = 0;
        this.f12719k = (iC & 128) != 0;
        this.f12720l = (iC & 64) != 0;
        int iPow = (int) Math.pow(2.0d, (iC & 7) + 1);
        this.f12730w = iPow;
        if (this.f12719k) {
            int[] iArrCode = Code(iPow);
            this.A = iArrCode;
            this.E = iArrCode;
        } else {
            this.E = this.f12733z;
            if (this.f12731x == this.G) {
                this.f12732y = 0;
            }
        }
        if (this.f12718i && (iArr = this.E) != null && iArr.length > 0) {
            int length = iArr.length;
            int i11 = this.G;
            if (length > i11) {
                int i12 = iArr[i11];
                iArr[i11] = 0;
                i10 = i12;
            }
        }
        if (this.E == null) {
            this.u = 1;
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
    private void b() {
        /*
            Method dump skipped, instruction units count: 276
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.huawei.hms.ads.ds.b():void");
    }

    private void c() {
        C();
        int iC = C();
        int i10 = (iC & 28) >> 2;
        this.f12728t = i10;
        if (i10 == 0) {
            this.f12728t = 1;
        }
        this.f12718i = (iC & 1) != 0;
        int iF = F() * 10;
        this.f12727s = iF;
        int i11 = this.f12712c;
        if (i11 > iF) {
            this.f12727s = i11;
        }
        this.G = C();
        C();
    }

    private void d() {
        do {
            h();
            if (this.X <= 0) {
                return;
            }
        } while (!D());
    }

    private void e() {
        int i10;
        try {
            i();
            int i11 = 0;
            int i12 = 0;
            int i13 = 8;
            int i14 = 1;
            while (true) {
                int i15 = this.Q;
                if (i11 >= i15) {
                    this.J = Code(this.Y, this.Code, this.V, this.J);
                    return;
                }
                if (this.f12720l) {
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
                int i16 = i12 + this.O;
                if (i16 < this.V) {
                    int i17 = this.Code;
                    int i18 = i16 * i17;
                    int i19 = this.N + i18;
                    int i20 = this.P;
                    int i21 = i19 + i20;
                    if (i18 + i17 < i21) {
                        i21 = i18 + i17;
                    }
                    int i22 = i20 * i11;
                    while (i19 < i21) {
                        int i23 = i22 + 1;
                        int i24 = this.E[this.f12725q[i22] & 255];
                        if (i24 != 0) {
                            this.Y[i19] = i24;
                        }
                        i19++;
                        i22 = i23;
                    }
                }
                i11++;
                i12 = i10;
            }
        } catch (Exception | StackOverflowError unused) {
            this.u = 1;
            ex.I(f12711b, "set pixel error");
        }
    }

    private void f() {
        this.u = 3;
    }

    private void g() {
        this.H = this.f12728t;
        this.R = this.N;
        this.T = this.O;
        this.U = this.P;
        this.W = this.Q;
        this.f12726r = this.f12732y;
        this.K = this.Y;
        this.f12718i = false;
        this.f12728t = 0;
        this.A = null;
        this.f12727s = this.f12712c;
    }

    private int h() {
        String str;
        String str2;
        int i10;
        int iC = C();
        this.X = iC;
        int i11 = 0;
        if (iC > 0) {
            while (true) {
                try {
                    int i12 = this.X;
                    if (i11 >= i12 || (i10 = this.f12713d.read(this.f12723o, i11, i12 - i11)) == -1) {
                        break;
                    }
                    i11 += i10;
                } catch (IOException unused) {
                    str = f12711b;
                    str2 = "read block IOException";
                    ex.I(str, str2);
                } catch (Exception unused2) {
                    str = f12711b;
                    str2 = "read block fail";
                    ex.I(str, str2);
                }
            }
            if (i11 < this.X) {
                this.u = 1;
            }
        }
        return i11;
    }

    private void i() {
        if (this.Y == null) {
            this.Y = new int[this.Code * this.V];
        }
        int i10 = this.H;
        if (i10 > 0) {
            if (3 == i10) {
                this.K = null;
            }
            int[] iArr = this.K;
            if (iArr != null) {
                this.Y = iArr;
                if (2 == i10) {
                    int i11 = !this.f12718i ? this.f12726r : 0;
                    for (int i12 = 0; i12 < this.W; i12++) {
                        int i13 = ((this.T + i12) * this.Code) + this.R;
                        int i14 = this.U + i13;
                        while (i13 < i14) {
                            this.Y[i13] = i11;
                            i13++;
                        }
                    }
                }
            }
        }
    }

    private boolean j() {
        boolean z10;
        synchronized (this.f12715f) {
            z10 = this.f12717h;
        }
        return z10;
    }

    public du Code() {
        if (I()) {
            Code(true);
            return null;
        }
        while (!j()) {
            if (D()) {
                Code(true);
                break;
            }
            int iC = C();
            if (iC != 0) {
                if (iC != 33) {
                    if (iC == 44) {
                        du duVarL = L();
                        if (duVarL != null) {
                            return duVarL;
                        }
                    } else if (iC != 59) {
                        this.u = 1;
                    } else {
                        Code(true);
                    }
                } else if (L == C()) {
                    c();
                } else {
                    d();
                }
            }
        }
        if (j()) {
            V();
        }
        return null;
    }

    public boolean I() {
        boolean z10;
        synchronized (this.f12714e) {
            z10 = this.f12716g;
        }
        return z10;
    }

    public void V() {
        synchronized (this.f12714e) {
            try {
                if (!this.f12716g) {
                    this.f12716g = true;
                    com.huawei.openalliance.ad.utils.aw.Code((Closeable) this.f12713d);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
