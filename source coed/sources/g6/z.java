package g6;

import android.os.Looper;
import android.util.SparseArray;
import c5.p0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import d7.j0;
import java.io.EOFException;
import java.io.IOException;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public class z implements l5.w {
    public boolean A;
    public Format B;
    public Format C;
    public int D;
    public boolean E;
    public boolean F;
    public long G;
    public boolean H;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final y f23346a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.e f23349d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.d.a f23350e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final Looper f23351f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public c f23352g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Format f23353h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public com.google.android.exoplayer2.drm.c f23354i;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f23361q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public int f23362r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int f23363s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int f23364t;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f23367x;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a f23347b = new a();
    public int j = 1000;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public int[] f23355k = new int[1000];

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long[] f23356l = new long[1000];

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long[] f23359o = new long[1000];

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public int[] f23358n = new int[1000];

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int[] f23357m = new int[1000];

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public l5.w.a[] f23360p = new l5.w.a[1000];

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final e0<b> f23348c = new e0(new a9.a(8));
    public long u = Long.MIN_VALUE;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public long f23365v = Long.MIN_VALUE;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public long f23366w = Long.MIN_VALUE;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f23369z = true;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f23368y = true;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f23370a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f23371b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public l5.w.a f23372c;
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Format f23373a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final com.google.android.exoplayer2.drm.e.b f23374b;

        public b(Format format, com.google.android.exoplayer2.drm.e.b bVar) {
            this.f23373a = format;
            this.f23374b = bVar;
        }
    }

    public interface c {
        void r();
    }

    public z(c7.m mVar, Looper looper, com.google.android.exoplayer2.drm.e eVar, com.google.android.exoplayer2.drm.d.a aVar) {
        this.f23351f = looper;
        this.f23349d = eVar;
        this.f23350e = aVar;
        this.f23346a = new y(mVar);
    }

    public final void A() {
        B(true);
        com.google.android.exoplayer2.drm.c cVar = this.f23354i;
        if (cVar != null) {
            cVar.b(this.f23350e);
            this.f23354i = null;
            this.f23353h = null;
        }
    }

    public final void B(boolean z10) {
        y yVar = this.f23346a;
        yVar.a(yVar.f23337d);
        y.a aVar = new y.a(yVar.f23335b, 0L);
        yVar.f23337d = aVar;
        yVar.f23338e = aVar;
        yVar.f23339f = aVar;
        yVar.f23340g = 0L;
        yVar.f23334a.c();
        this.f23361q = 0;
        this.f23362r = 0;
        this.f23363s = 0;
        this.f23364t = 0;
        this.f23368y = true;
        this.u = Long.MIN_VALUE;
        this.f23365v = Long.MIN_VALUE;
        this.f23366w = Long.MIN_VALUE;
        this.f23367x = false;
        e0<b> e0Var = this.f23348c;
        SparseArray<V> sparseArray = e0Var.f23205b;
        for (int i10 = 0; i10 < sparseArray.size(); i10++) {
            e0Var.f23206c.b(sparseArray.valueAt(i10));
        }
        e0Var.f23204a = -1;
        sparseArray.clear();
        if (z10) {
            this.B = null;
            this.C = null;
            this.f23369z = true;
        }
    }

    public final synchronized void C() {
        this.f23364t = 0;
        y yVar = this.f23346a;
        yVar.f23338e = yVar.f23337d;
    }

    public final int D(c7.g gVar, int i10, boolean z10) throws IOException {
        y yVar = this.f23346a;
        int iC = yVar.c(i10);
        y.a aVar = yVar.f23339f;
        c7.a aVar2 = aVar.f23344d;
        int i11 = gVar.read(aVar2.f5361a, ((int) (yVar.f23340g - aVar.f23341a)) + aVar2.f5362b, iC);
        if (i11 == -1) {
            if (z10) {
                return -1;
            }
            throw new EOFException();
        }
        long j = yVar.f23340g + ((long) i11);
        yVar.f23340g = j;
        y.a aVar3 = yVar.f23339f;
        if (j == aVar3.f23342b) {
            yVar.f23339f = aVar3.f23345e;
        }
        return i11;
    }

    public final synchronized boolean E(long j, boolean z10) throws Throwable {
        try {
            try {
                C();
                int iR = r(this.f23364t);
                int i10 = this.f23364t;
                int i11 = this.f23361q;
                if (!(i10 != i11) || j < this.f23359o[iR] || (j > this.f23366w && !z10)) {
                    return false;
                }
                int iL = l(iR, i11 - i10, j, true);
                if (iL == -1) {
                    return false;
                }
                this.u = j;
                this.f23364t += iL;
                return true;
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            throw th;
        }
    }

    /* JADX WARN: Code duplicated, block: B:9:0x000e  */
    public final synchronized void F(int i10) {
        boolean z10;
        if (i10 >= 0) {
            try {
                if (this.f23364t + i10 <= this.f23361q) {
                    z10 = true;
                } else {
                    z10 = false;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        } else {
            z10 = false;
        }
        d7.a.b(z10);
        this.f23364t += i10;
    }

    @Override // l5.w
    public final void a(int i10, d7.x xVar) {
        c(i10, xVar);
    }

    /* JADX WARN: Code duplicated, block: B:18:0x0055 A[Catch: all -> 0x0052, TryCatch #0 {all -> 0x0052, blocks: (B:4:0x000a, B:8:0x0017, B:13:0x0027, B:15:0x003e, B:19:0x0057, B:81:0x010d, B:73:0x00f8, B:76:0x0100, B:18:0x0055), top: B:91:0x000a }] */
    /* JADX WARN: Code duplicated, block: B:21:0x0061  */
    /* JADX WARN: Code duplicated, block: B:80:0x010c  */
    @Override // l5.w
    public final void b(Format format) {
        boolean z10;
        d7.s.b bVarF;
        int iC;
        Format formatM = m(format);
        boolean z11 = false;
        this.A = false;
        this.B = format;
        synchronized (this) {
            try {
                this.f23369z = false;
                if (!j0.a(formatM, this.C)) {
                    if (this.f23348c.f23205b.size() == 0) {
                        this.C = formatM;
                    } else {
                        SparseArray<V> sparseArray = this.f23348c.f23205b;
                        if (((b) sparseArray.valueAt(sparseArray.size() - 1)).f23373a.equals(formatM)) {
                            SparseArray<V> sparseArray2 = this.f23348c.f23205b;
                            this.C = ((b) sparseArray2.valueAt(sparseArray2.size() - 1)).f23373a;
                        } else {
                            this.C = formatM;
                        }
                    }
                    Format format2 = this.C;
                    String str = format2.f9425l;
                    String str2 = format2.f9423i;
                    ArrayList<d7.s.a> arrayList = d7.s.f21548a;
                    if (str != null) {
                        switch (str) {
                            case "audio/eac3-joc":
                            case "audio/mpeg-L1":
                            case "audio/mpeg-L2":
                            case "audio/ac3":
                            case "audio/raw":
                            case "audio/eac3":
                            case "audio/flac":
                            case "audio/mpeg":
                            case "audio/g711-alaw":
                            case "audio/g711-mlaw":
                                z10 = true;
                                break;
                            case "audio/mp4a-latm":
                                if (str2 != null && (bVarF = d7.s.f(str2)) != null && (iC = e5.a.c(bVarF.f21551b)) != 0 && iC != 16) {
                                    z10 = true;
                                    break;
                                } else {
                                    z10 = false;
                                    break;
                                }
                                break;
                            default:
                                z10 = false;
                                break;
                        }
                    } else {
                        z10 = false;
                    }
                    this.E = z10;
                    this.F = false;
                    z11 = true;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        c cVar = this.f23352g;
        if (cVar == null || !z11) {
            return;
        }
        cVar.r();
    }

    @Override // l5.w
    public final void c(int i10, d7.x xVar) {
        while (true) {
            y yVar = this.f23346a;
            if (i10 <= 0) {
                yVar.getClass();
                return;
            }
            int iC = yVar.c(i10);
            y.a aVar = yVar.f23339f;
            c7.a aVar2 = aVar.f23344d;
            xVar.c(((int) (yVar.f23340g - aVar.f23341a)) + aVar2.f5362b, aVar2.f5361a, iC);
            i10 -= iC;
            long j = yVar.f23340g + ((long) iC);
            yVar.f23340g = j;
            y.a aVar3 = yVar.f23339f;
            if (j == aVar3.f23342b) {
                yVar.f23339f = aVar3.f23345e;
            }
        }
    }

    /* JADX WARN: Code duplicated, block: B:24:0x004e  */
    @Override // l5.w
    public void d(long j, int i10, int i11, int i12, l5.w.a aVar) {
        int i13;
        if (this.A) {
            Format format = this.B;
            d7.a.e(format);
            b(format);
        }
        int i14 = i10 & 1;
        boolean z10 = true;
        boolean z11 = i14 != 0;
        if (this.f23368y) {
            if (!z11) {
                return;
            } else {
                this.f23368y = false;
            }
        }
        long j10 = this.G + j;
        if (!this.E) {
            i13 = i10;
        } else {
            if (j10 < this.u) {
                return;
            }
            if (i14 == 0) {
                if (!this.F) {
                    d7.p.f("SampleQueue", "Overriding unexpected non-sync sample for format: " + this.C);
                    this.F = true;
                }
                i13 = i10 | 1;
            } else {
                i13 = i10;
            }
        }
        if (this.H) {
            if (!z11) {
                return;
            }
            synchronized (this) {
                if (this.f23361q == 0) {
                    z10 = j10 > this.f23365v;
                } else if (o() >= j10) {
                    z10 = false;
                } else {
                    int i15 = this.f23361q;
                    int iR = r(i15 - 1);
                    while (i15 > this.f23364t && this.f23359o[iR] >= j10) {
                        i15--;
                        iR--;
                        if (iR == -1) {
                            iR = this.j - 1;
                        }
                    }
                    j(this.f23362r + i15);
                }
            }
            if (!z10) {
                return;
            } else {
                this.H = false;
            }
        }
        f(j10, i13, (this.f23346a.f23340g - ((long) i11)) - ((long) i12), i11, aVar);
    }

    @Override // l5.w
    public final int e(c7.g gVar, int i10, boolean z10) {
        return D(gVar, i10, z10);
    }

    /* JADX WARN: Code duplicated, block: B:23:0x007e A[Catch: all -> 0x0021, TryCatch #0 {all -> 0x0021, blocks: (B:3:0x0001, B:5:0x0007, B:9:0x001d, B:12:0x0024, B:16:0x002c, B:21:0x0065, B:44:0x00e2, B:46:0x00eb, B:23:0x007e, B:25:0x0082, B:27:0x0092, B:29:0x00aa, B:33:0x00b3, B:34:0x00b8, B:36:0x00be, B:40:0x00cc, B:42:0x00d1, B:43:0x00df, B:26:0x0090), top: B:51:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:25:0x0082 A[Catch: all -> 0x0021, TryCatch #0 {all -> 0x0021, blocks: (B:3:0x0001, B:5:0x0007, B:9:0x001d, B:12:0x0024, B:16:0x002c, B:21:0x0065, B:44:0x00e2, B:46:0x00eb, B:23:0x007e, B:25:0x0082, B:27:0x0092, B:29:0x00aa, B:33:0x00b3, B:34:0x00b8, B:36:0x00be, B:40:0x00cc, B:42:0x00d1, B:43:0x00df, B:26:0x0090), top: B:51:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:26:0x0090 A[Catch: all -> 0x0021, TryCatch #0 {all -> 0x0021, blocks: (B:3:0x0001, B:5:0x0007, B:9:0x001d, B:12:0x0024, B:16:0x002c, B:21:0x0065, B:44:0x00e2, B:46:0x00eb, B:23:0x007e, B:25:0x0082, B:27:0x0092, B:29:0x00aa, B:33:0x00b3, B:34:0x00b8, B:36:0x00be, B:40:0x00cc, B:42:0x00d1, B:43:0x00df, B:26:0x0090), top: B:51:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:29:0x00aa A[Catch: all -> 0x0021, TryCatch #0 {all -> 0x0021, blocks: (B:3:0x0001, B:5:0x0007, B:9:0x001d, B:12:0x0024, B:16:0x002c, B:21:0x0065, B:44:0x00e2, B:46:0x00eb, B:23:0x007e, B:25:0x0082, B:27:0x0092, B:29:0x00aa, B:33:0x00b3, B:34:0x00b8, B:36:0x00be, B:40:0x00cc, B:42:0x00d1, B:43:0x00df, B:26:0x0090), top: B:51:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:31:0x00b0  */
    /* JADX WARN: Code duplicated, block: B:32:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:36:0x00be A[Catch: all -> 0x0021, TryCatch #0 {all -> 0x0021, blocks: (B:3:0x0001, B:5:0x0007, B:9:0x001d, B:12:0x0024, B:16:0x002c, B:21:0x0065, B:44:0x00e2, B:46:0x00eb, B:23:0x007e, B:25:0x0082, B:27:0x0092, B:29:0x00aa, B:33:0x00b3, B:34:0x00b8, B:36:0x00be, B:40:0x00cc, B:42:0x00d1, B:43:0x00df, B:26:0x0090), top: B:51:0x0001 }] */
    /* JADX WARN: Code duplicated, block: B:38:0x00c9  */
    /* JADX WARN: Code duplicated, block: B:39:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:42:0x00d1 A[Catch: all -> 0x0021, TryCatch #0 {all -> 0x0021, blocks: (B:3:0x0001, B:5:0x0007, B:9:0x001d, B:12:0x0024, B:16:0x002c, B:21:0x0065, B:44:0x00e2, B:46:0x00eb, B:23:0x007e, B:25:0x0082, B:27:0x0092, B:29:0x00aa, B:33:0x00b3, B:34:0x00b8, B:36:0x00be, B:40:0x00cc, B:42:0x00d1, B:43:0x00df, B:26:0x0090), top: B:51:0x0001 }] */
    /* JADX WARN: Type inference incomplete: some casts might be missing */
    public final synchronized void f(long j, int i10, long j10, int i11, l5.w.a aVar) {
        com.google.android.exoplayer2.drm.e eVar;
        com.google.android.exoplayer2.drm.e.b bVarB;
        e0<b> e0Var;
        int i12;
        SparseArray<V> sparseArray;
        int iKeyAt;
        boolean z10;
        boolean z11;
        try {
            int i13 = this.f23361q;
            if (i13 > 0) {
                int iR = r(i13 - 1);
                d7.a.b(this.f23356l[iR] + ((long) this.f23357m[iR]) <= j10);
            }
            this.f23367x = (536870912 & i10) != 0;
            this.f23366w = Math.max(this.f23366w, j);
            int iR2 = r(this.f23361q);
            this.f23359o[iR2] = j;
            this.f23356l[iR2] = j10;
            this.f23357m[iR2] = i11;
            this.f23358n[iR2] = i10;
            this.f23360p[iR2] = aVar;
            this.f23355k[iR2] = this.D;
            if (this.f23348c.f23205b.size() == 0) {
                eVar = this.f23349d;
                if (eVar != null) {
                    Looper looper = this.f23351f;
                    looper.getClass();
                    bVarB = eVar.b(looper, this.f23350e, this.C);
                } else {
                    bVarB = com.google.android.exoplayer2.drm.e.b.Y8;
                }
                e0Var = this.f23348c;
                i12 = this.f23362r + this.f23361q;
                Format format = this.C;
                format.getClass();
                Object bVar = new b(format, bVarB);
                sparseArray = e0Var.f23205b;
                if (e0Var.f23204a == -1) {
                    if (sparseArray.size() == 0) {
                        z11 = true;
                    } else {
                        z11 = false;
                    }
                    d7.a.d(z11);
                    e0Var.f23204a = 0;
                }
                if (sparseArray.size() > 0) {
                    iKeyAt = sparseArray.keyAt(sparseArray.size() - 1);
                    if (i12 >= iKeyAt) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                    d7.a.b(z10);
                    if (iKeyAt == i12) {
                        e0Var.f23206c.b(sparseArray.valueAt(sparseArray.size() - 1));
                    }
                }
                sparseArray.append(i12, (V) bVar);
            } else {
                SparseArray<V> sparseArray2 = this.f23348c.f23205b;
                if (!((b) sparseArray2.valueAt(sparseArray2.size() - 1)).f23373a.equals(this.C)) {
                    eVar = this.f23349d;
                    if (eVar != null) {
                        Looper looper2 = this.f23351f;
                        looper2.getClass();
                        bVarB = eVar.b(looper2, this.f23350e, this.C);
                    } else {
                        bVarB = com.google.android.exoplayer2.drm.e.b.Y8;
                    }
                    e0Var = this.f23348c;
                    i12 = this.f23362r + this.f23361q;
                    Format format2 = this.C;
                    format2.getClass();
                    Object bVar2 = new b(format2, bVarB);
                    sparseArray = e0Var.f23205b;
                    if (e0Var.f23204a == -1) {
                        if (sparseArray.size() == 0) {
                            z11 = true;
                        } else {
                            z11 = false;
                        }
                        d7.a.d(z11);
                        e0Var.f23204a = 0;
                    }
                    if (sparseArray.size() > 0) {
                        iKeyAt = sparseArray.keyAt(sparseArray.size() - 1);
                        if (i12 >= iKeyAt) {
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                        d7.a.b(z10);
                        if (iKeyAt == i12) {
                            e0Var.f23206c.b(sparseArray.valueAt(sparseArray.size() - 1));
                        }
                    }
                    sparseArray.append(i12, (V) bVar2);
                }
            }
            int i14 = this.f23361q + 1;
            this.f23361q = i14;
            int i15 = this.j;
            if (i14 == i15) {
                int i16 = i15 + 1000;
                int[] iArr = new int[i16];
                long[] jArr = new long[i16];
                long[] jArr2 = new long[i16];
                int[] iArr2 = new int[i16];
                int[] iArr3 = new int[i16];
                l5.w.a[] aVarArr = new l5.w.a[i16];
                int i17 = this.f23363s;
                int i18 = i15 - i17;
                System.arraycopy(this.f23356l, i17, jArr, 0, i18);
                System.arraycopy(this.f23359o, this.f23363s, jArr2, 0, i18);
                System.arraycopy(this.f23358n, this.f23363s, iArr2, 0, i18);
                System.arraycopy(this.f23357m, this.f23363s, iArr3, 0, i18);
                System.arraycopy(this.f23360p, this.f23363s, aVarArr, 0, i18);
                System.arraycopy(this.f23355k, this.f23363s, iArr, 0, i18);
                int i19 = this.f23363s;
                System.arraycopy(this.f23356l, 0, jArr, i18, i19);
                System.arraycopy(this.f23359o, 0, jArr2, i18, i19);
                System.arraycopy(this.f23358n, 0, iArr2, i18, i19);
                System.arraycopy(this.f23357m, 0, iArr3, i18, i19);
                System.arraycopy(this.f23360p, 0, aVarArr, i18, i19);
                System.arraycopy(this.f23355k, 0, iArr, i18, i19);
                this.f23356l = jArr;
                this.f23359o = jArr2;
                this.f23358n = iArr2;
                this.f23357m = iArr3;
                this.f23360p = aVarArr;
                this.f23355k = iArr;
                this.f23363s = 0;
                this.j = i16;
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }

    public final long g(int i10) {
        this.f23365v = Math.max(this.f23365v, p(i10));
        this.f23361q -= i10;
        int i11 = this.f23362r + i10;
        this.f23362r = i11;
        int i12 = this.f23363s + i10;
        this.f23363s = i12;
        int i13 = this.j;
        if (i12 >= i13) {
            this.f23363s = i12 - i13;
        }
        int i14 = this.f23364t - i10;
        this.f23364t = i14;
        int i15 = 0;
        if (i14 < 0) {
            this.f23364t = 0;
        }
        e0<b> e0Var = this.f23348c;
        SparseArray<V> sparseArray = e0Var.f23205b;
        while (i15 < sparseArray.size() - 1) {
            int i16 = i15 + 1;
            if (i11 < sparseArray.keyAt(i16)) {
                break;
            }
            e0Var.f23206c.b(sparseArray.valueAt(i15));
            sparseArray.removeAt(i15);
            int i17 = e0Var.f23204a;
            if (i17 > 0) {
                e0Var.f23204a = i17 - 1;
            }
            i15 = i16;
        }
        if (this.f23361q != 0) {
            return this.f23356l[this.f23363s];
        }
        int i18 = this.f23363s;
        if (i18 == 0) {
            i18 = this.j;
        }
        int i19 = i18 - 1;
        return this.f23356l[i19] + ((long) this.f23357m[i19]);
    }

    /* JADX WARN: Code duplicated, block: B:9:0x0013  */
    public final void h(long j, boolean z10, boolean z11) throws Throwable {
        Throwable th2;
        y yVar = this.f23346a;
        synchronized (this) {
            try {
                try {
                    int i10 = this.f23361q;
                    long jG = -1;
                    if (i10 != 0) {
                        long[] jArr = this.f23359o;
                        int i11 = this.f23363s;
                        if (j >= jArr[i11]) {
                            if (z11) {
                                try {
                                    int i12 = this.f23364t;
                                    if (i12 != i10) {
                                        i10 = i12 + 1;
                                    }
                                } catch (Throwable th3) {
                                    th2 = th3;
                                    throw th2;
                                }
                            }
                            int iL = l(i11, i10, j, z10);
                            if (iL != -1) {
                                jG = g(iL);
                            }
                        }
                    }
                    yVar.b(jG);
                } catch (Throwable th4) {
                    th = th4;
                    th2 = th;
                    throw th2;
                }
            } catch (Throwable th5) {
                th = th5;
                th2 = th;
                throw th2;
            }
        }
    }

    public final void i() {
        long jG;
        y yVar = this.f23346a;
        synchronized (this) {
            int i10 = this.f23361q;
            jG = i10 == 0 ? -1L : g(i10);
        }
        yVar.b(jG);
    }

    public final long j(int i10) {
        int i11 = this.f23362r;
        int i12 = this.f23361q;
        int i13 = (i11 + i12) - i10;
        boolean z10 = false;
        d7.a.b(i13 >= 0 && i13 <= i12 - this.f23364t);
        int i14 = this.f23361q - i13;
        this.f23361q = i14;
        this.f23366w = Math.max(this.f23365v, p(i14));
        if (i13 == 0 && this.f23367x) {
            z10 = true;
        }
        this.f23367x = z10;
        e0<b> e0Var = this.f23348c;
        SparseArray<V> sparseArray = e0Var.f23205b;
        for (int size = sparseArray.size() - 1; size >= 0 && i10 < sparseArray.keyAt(size); size--) {
            e0Var.f23206c.b(sparseArray.valueAt(size));
            sparseArray.removeAt(size);
        }
        e0Var.f23204a = sparseArray.size() > 0 ? Math.min(e0Var.f23204a, sparseArray.size() - 1) : -1;
        int i15 = this.f23361q;
        if (i15 == 0) {
            return 0L;
        }
        int iR = r(i15 - 1);
        return this.f23356l[iR] + ((long) this.f23357m[iR]);
    }

    public final void k(int i10) {
        long j;
        long j10 = j(i10);
        y yVar = this.f23346a;
        int i11 = yVar.f23335b;
        yVar.f23340g = j10;
        if (j10 != 0) {
            y.a aVar = yVar.f23337d;
            if (j10 != aVar.f23341a) {
                while (true) {
                    long j11 = yVar.f23340g;
                    j = aVar.f23342b;
                    if (j11 <= j) {
                        break;
                    } else {
                        aVar = aVar.f23345e;
                    }
                }
                y.a aVar2 = aVar.f23345e;
                yVar.a(aVar2);
                y.a aVar3 = new y.a(i11, j);
                aVar.f23345e = aVar3;
                if (yVar.f23340g == j) {
                    aVar = aVar3;
                }
                yVar.f23339f = aVar;
                if (yVar.f23338e == aVar2) {
                    yVar.f23338e = aVar3;
                    return;
                }
                return;
            }
        }
        yVar.a(yVar.f23337d);
        y.a aVar4 = new y.a(i11, yVar.f23340g);
        yVar.f23337d = aVar4;
        yVar.f23338e = aVar4;
        yVar.f23339f = aVar4;
    }

    public final int l(int i10, int i11, long j, boolean z10) {
        int i12 = -1;
        for (int i13 = 0; i13 < i11; i13++) {
            long j10 = this.f23359o[i10];
            if (j10 > j) {
                break;
            }
            if (!z10 || (this.f23358n[i10] & 1) != 0) {
                if (j10 == j) {
                    return i13;
                }
                i12 = i13;
            }
            i10++;
            if (i10 == this.j) {
                i10 = 0;
            }
        }
        return i12;
    }

    public Format m(Format format) {
        if (this.G == 0 || format.f9429p == Long.MAX_VALUE) {
            return format;
        }
        Format.b bVarA = format.a();
        bVarA.f9452o = format.f9429p + this.G;
        return new Format(bVarA);
    }

    public final synchronized long n() {
        return this.f23366w;
    }

    public final synchronized long o() {
        return Math.max(this.f23365v, p(this.f23364t));
    }

    public final long p(int i10) {
        long jMax = Long.MIN_VALUE;
        if (i10 == 0) {
            return Long.MIN_VALUE;
        }
        int iR = r(i10 - 1);
        for (int i11 = 0; i11 < i10; i11++) {
            jMax = Math.max(jMax, this.f23359o[iR]);
            if ((this.f23358n[iR] & 1) != 0) {
                return jMax;
            }
            iR--;
            if (iR == -1) {
                iR = this.j - 1;
            }
        }
        return jMax;
    }

    public final int q() {
        return this.f23362r + this.f23364t;
    }

    public final int r(int i10) {
        int i11 = this.f23363s + i10;
        int i12 = this.j;
        return i11 < i12 ? i11 : i11 - i12;
    }

    public final synchronized int s(long j, boolean z10) throws Throwable {
        try {
            try {
                int iR = r(this.f23364t);
                int i10 = this.f23364t;
                int i11 = this.f23361q;
                if (!(i10 != i11) || j < this.f23359o[iR]) {
                    return 0;
                }
                if (j > this.f23366w && z10) {
                    return i11 - i10;
                }
                int iL = l(iR, i11 - i10, j, true);
                if (iL == -1) {
                    return 0;
                }
                return iL;
            } catch (Throwable th2) {
                th = th2;
                throw th;
            }
        } catch (Throwable th3) {
            th = th3;
            throw th;
        }
    }

    public final synchronized Format t() {
        return this.f23369z ? null : this.C;
    }

    public final synchronized boolean u(boolean z10) {
        Format format;
        boolean z11 = false;
        if (this.f23364t != this.f23361q) {
            if (((b) this.f23348c.a(q())).f23373a != this.f23353h) {
                return true;
            }
            return v(r(this.f23364t));
        }
        if (z10 || this.f23367x || ((format = this.C) != null && format != this.f23353h)) {
            z11 = true;
        }
        return z11;
    }

    public final boolean v(int i10) {
        com.google.android.exoplayer2.drm.c cVar = this.f23354i;
        if (cVar == null || cVar.getState() == 4) {
            return true;
        }
        return (this.f23358n[i10] & 1073741824) == 0 && this.f23354i.d();
    }

    public final void w() throws IOException {
        com.google.android.exoplayer2.drm.c cVar = this.f23354i;
        if (cVar == null || cVar.getState() != 1) {
            return;
        }
        com.google.android.exoplayer2.drm.c.a error = this.f23354i.getError();
        error.getClass();
        throw error;
    }

    public final void x(Format format, p0 p0Var) {
        Format format2;
        Format format3 = this.f23353h;
        boolean z10 = format3 == null;
        DrmInitData drmInitData = z10 ? null : format3.f9428o;
        this.f23353h = format;
        DrmInitData drmInitData2 = format.f9428o;
        com.google.android.exoplayer2.drm.e eVar = this.f23349d;
        if (eVar != null) {
            Class<? extends h5.i> clsC = eVar.c(format);
            Format.b bVarA = format.a();
            bVarA.D = clsC;
            format2 = new Format(bVarA);
        } else {
            format2 = format;
        }
        p0Var.f5201b = format2;
        p0Var.f5200a = this.f23354i;
        if (eVar == null) {
            return;
        }
        if (z10 || !j0.a(drmInitData, drmInitData2)) {
            com.google.android.exoplayer2.drm.c cVar = this.f23354i;
            Looper looper = this.f23351f;
            looper.getClass();
            com.google.android.exoplayer2.drm.d.a aVar = this.f23350e;
            com.google.android.exoplayer2.drm.c cVarA = eVar.a(looper, aVar, format);
            this.f23354i = cVarA;
            p0Var.f5200a = cVarA;
            if (cVar != null) {
                cVar.b(aVar);
            }
        }
    }

    public final synchronized int y() {
        try {
        } catch (Throwable th2) {
            throw th2;
        }
        return this.f23364t != this.f23361q ? this.f23355k[r(this.f23364t)] : this.D;
    }

    public final int z(p0 p0Var, f5.g gVar, int i10, boolean z10) {
        int i11;
        boolean z11 = (i10 & 2) != 0;
        a aVar = this.f23347b;
        synchronized (this) {
            try {
                gVar.f22714d = false;
                i11 = -3;
                if (this.f23364t != this.f23361q) {
                    Format format = ((b) this.f23348c.a(q())).f23373a;
                    if (z11 || format != this.f23353h) {
                        x(format, p0Var);
                        i11 = -5;
                    } else {
                        int iR = r(this.f23364t);
                        if (v(iR)) {
                            gVar.f22699a = this.f23358n[iR];
                            long j = this.f23359o[iR];
                            gVar.f22715e = j;
                            if (j < this.u) {
                                gVar.c(Integer.MIN_VALUE);
                            }
                            aVar.f23370a = this.f23357m[iR];
                            aVar.f23371b = this.f23356l[iR];
                            aVar.f23372c = this.f23360p[iR];
                            i11 = -4;
                        } else {
                            gVar.f22714d = true;
                        }
                    }
                } else if (z10 || this.f23367x) {
                    gVar.f22699a = 4;
                    i11 = -4;
                } else {
                    Format format2 = this.C;
                    if (format2 != null && (z11 || format2 != this.f23353h)) {
                        x(format2, p0Var);
                        i11 = -5;
                    }
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (i11 == -4 && !gVar.g(4)) {
            boolean z12 = (i10 & 1) != 0;
            if ((i10 & 4) == 0) {
                if (z12) {
                    y yVar = this.f23346a;
                    y.f(yVar.f23338e, gVar, this.f23347b, yVar.f23336c);
                } else {
                    y yVar2 = this.f23346a;
                    yVar2.f23338e = y.f(yVar2.f23338e, gVar, this.f23347b, yVar2.f23336c);
                }
            }
            if (!z12) {
                this.f23364t++;
            }
        }
        return i11;
    }
}
