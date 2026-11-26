package l6;

import android.net.Uri;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.id3.PrivFrame;
import d7.g0;
import d7.j0;
import d7.s;
import d7.x;
import java.io.EOFException;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.math.BigInteger;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;
import q9.l0;
import q9.r;
import v5.c0;

/* JADX INFO: loaded from: classes.dex */
public final class i extends i6.m {
    public static final AtomicInteger L = new AtomicInteger();
    public final boolean A;
    public final boolean B;
    public b C;
    public l D;
    public int E;
    public boolean F;
    public volatile boolean G;
    public boolean H;
    public r<Integer> I;
    public boolean J;
    public boolean K;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f27424k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f27425l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final Uri f27426m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f27427n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final int f27428o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final c7.i f27429p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final c7.l f27430q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final b f27431r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final boolean f27432s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final boolean f27433t;
    public final g0 u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public final h f27434v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public final List<Format> f27435w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final DrmInitData f27436x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public final c6.a f27437y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final x f27438z;

    public i(h hVar, c7.i iVar, c7.l lVar, Format format, boolean z10, c7.i iVar2, c7.l lVar2, boolean z11, Uri uri, List<Format> list, int i10, Object obj, long j, long j10, long j11, int i11, boolean z12, int i12, boolean z13, boolean z14, g0 g0Var, DrmInitData drmInitData, b bVar, c6.a aVar, x xVar, boolean z15) {
        super(iVar, lVar, format, i10, obj, j, j10, j11);
        this.A = z10;
        this.f27428o = i11;
        this.K = z12;
        this.f27425l = i12;
        this.f27430q = lVar2;
        this.f27429p = iVar2;
        this.F = lVar2 != null;
        this.B = z11;
        this.f27426m = uri;
        this.f27432s = z14;
        this.u = g0Var;
        this.f27433t = z13;
        this.f27434v = hVar;
        this.f27435w = list;
        this.f27436x = drmInitData;
        this.f27431r = bVar;
        this.f27437y = aVar;
        this.f27438z = xVar;
        this.f27427n = z15;
        r.b bVar2 = r.f31581b;
        this.I = l0.f31543e;
        this.f27424k = L.getAndIncrement();
    }

    public static byte[] f(String str) {
        if (cd.f.u(str).startsWith("0x")) {
            str = str.substring(2);
        }
        byte[] byteArray = new BigInteger(str, 16).toByteArray();
        byte[] bArr = new byte[16];
        int length = byteArray.length > 16 ? byteArray.length - 16 : 0;
        System.arraycopy(byteArray, length, bArr, (16 - byteArray.length) + length, byteArray.length - length);
        return bArr;
    }

    @Override // c7.x.d
    public final void a() throws IOException {
        b bVar;
        this.D.getClass();
        if (this.C == null && (bVar = this.f27431r) != null) {
            l5.h hVar = bVar.f27389a;
            if ((hVar instanceof c0) || (hVar instanceof s5.d)) {
                this.C = bVar;
                this.F = false;
            }
        }
        c7.l lVar = this.f27430q;
        c7.i iVar = this.f27429p;
        if (this.F) {
            iVar.getClass();
            lVar.getClass();
            e(iVar, lVar, this.B);
            this.E = 0;
            this.F = false;
        }
        if (this.G) {
            return;
        }
        if (!this.f27433t) {
            try {
                g0 g0Var = this.u;
                boolean z10 = this.f27432s;
                long j = this.f24370g;
                synchronized (g0Var) {
                    try {
                        d7.a.d(g0Var.f21501a == 9223372036854775806L);
                        if (g0Var.f21502b == -9223372036854775807L) {
                            if (z10) {
                                g0Var.f21504d.set(Long.valueOf(j));
                            } else {
                                while (g0Var.f21502b == -9223372036854775807L) {
                                    g0Var.wait();
                                }
                            }
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
                e(this.f24372i, this.f24365b, this.A);
            } catch (InterruptedException unused) {
                throw new InterruptedIOException();
            }
        }
        this.H = !this.G;
    }

    @Override // c7.x.d
    public final void b() {
        this.G = true;
    }

    @Override // i6.m
    public final boolean d() {
        throw null;
    }

    @RequiresNonNull({"output"})
    public final void e(c7.i iVar, c7.l lVar, boolean z10) throws IOException {
        c7.l lVarB;
        long j;
        boolean z11 = false;
        if (z10) {
            z11 = this.E != 0;
            lVarB = lVar;
        } else {
            lVarB = lVar.b(this.E);
        }
        try {
            try {
                l5.e eVarH = h(iVar, lVarB);
                if (z11) {
                    eVarH.n(this.E);
                }
                while (!this.G && this.C.f27389a.i(eVarH, b.f27388d) == 0) {
                    try {
                        try {
                        } catch (EOFException e10) {
                            if ((this.f24367d.f9419e & 16384) == 0) {
                                throw e10;
                            }
                            this.C.f27389a.b(0L, 0L);
                            j = eVarH.f27330d;
                        }
                    } catch (Throwable th2) {
                        this.E = (int) (eVarH.f27330d - lVar.f5418e);
                        throw th2;
                    }
                }
                j = eVarH.f27330d;
                this.E = (int) (j - lVar.f5418e);
                j0.h(iVar);
            } catch (c7.j e11) {
                if (s.k(this.f24367d.f9425l)) {
                    int i10 = e11.f5408a;
                    if (i10 == 2004 || i10 == 2006 || i10 == 2005) {
                        j0.h(iVar);
                        return;
                    }
                }
                throw e11;
            }
        } catch (Throwable th3) {
            j0.h(iVar);
            throw th3;
        }
    }

    public final int g(int i10) {
        d7.a.d(!this.f27427n);
        if (i10 >= this.I.size()) {
            return 0;
        }
        return this.I.get(i10).intValue();
    }

    /* JADX WARN: Code duplicated, block: B:8:0x0031  */
    @EnsuresNonNull({"extractor"})
    @RequiresNonNull({"output"})
    public final l5.e h(c7.i iVar, c7.l lVar) throws Throwable {
        long jK;
        b bVarA;
        l5.h dVar;
        l5.e eVar = new l5.e(iVar, lVar.f5418e, iVar.m(lVar));
        int i10 = 0;
        if (this.C == null) {
            x xVar = this.f27438z;
            eVar.f27332f = 0;
            try {
                xVar.x(10);
                eVar.b(xVar.f21581a, 0, 10, false);
                if (xVar.s() != 4801587) {
                    jK = -9223372036854775807L;
                    break;
                }
                xVar.B(3);
                int iP = xVar.p();
                int i11 = iP + 10;
                byte[] bArr = xVar.f21581a;
                if (i11 > bArr.length) {
                    xVar.x(i11);
                    System.arraycopy(bArr, 0, xVar.f21581a, 0, 10);
                }
                eVar.b(xVar.f21581a, 10, iP, false);
                Metadata metadataS = this.f27437y.s(iP, xVar.f21581a);
                if (metadataS == null) {
                    jK = -9223372036854775807L;
                    break;
                }
                Metadata.Entry[] entryArr = metadataS.f9548a;
                int length = entryArr.length;
                int i12 = 0;
                while (true) {
                    if (i12 >= length) {
                        jK = -9223372036854775807L;
                        break;
                    }
                    Metadata.Entry entry = entryArr[i12];
                    if (entry instanceof PrivFrame) {
                        PrivFrame privFrame = (PrivFrame) entry;
                        if ("com.apple.streaming.transportStreamTimestamp".equals(privFrame.f9619b)) {
                            System.arraycopy(privFrame.f9620c, 0, xVar.f21581a, 0, 8);
                            xVar.A(0);
                            xVar.z(8);
                            jK = xVar.k() & 8589934591L;
                            break;
                        }
                    }
                    i12++;
                }
            } catch (EOFException unused) {
            }
            eVar.f27332f = 0;
            b bVar = this.f27431r;
            if (bVar != null) {
                l5.h hVar = bVar.f27389a;
                g0 g0Var = bVar.f27391c;
                Format format = bVar.f27390b;
                d7.a.d(!((hVar instanceof c0) || (hVar instanceof s5.d)));
                if (hVar instanceof n) {
                    dVar = new n(format.f9417c, g0Var);
                } else if (hVar instanceof v5.e) {
                    dVar = new v5.e(0);
                } else if (hVar instanceof v5.a) {
                    dVar = new v5.a();
                } else if (hVar instanceof v5.c) {
                    dVar = new v5.c();
                } else {
                    if (!(hVar instanceof r5.d)) {
                        throw new IllegalStateException("Unexpected extractor type for recreation: ".concat(hVar.getClass().getSimpleName()));
                    }
                    dVar = new r5.d(0);
                }
                bVarA = new b(dVar, format, g0Var);
            } else {
                bVarA = this.f27434v.a(lVar.f5414a, this.f24367d, this.f27435w, this.u, iVar.c(), eVar);
            }
            this.C = bVarA;
            l5.h hVar2 = bVarA.f27389a;
            if ((hVar2 instanceof v5.e) || (hVar2 instanceof v5.a) || (hVar2 instanceof v5.c) || (hVar2 instanceof r5.d)) {
                l lVar2 = this.D;
                long jB = jK != -9223372036854775807L ? this.u.b(jK) : this.f24370g;
                if (lVar2.U != jB) {
                    lVar2.U = jB;
                    l.b[] bVarArr = lVar2.u;
                    for (l.b bVar2 : bVarArr) {
                        if (bVar2.G != jB) {
                            bVar2.G = jB;
                            bVar2.A = true;
                        }
                    }
                }
            } else {
                l lVar3 = this.D;
                if (lVar3.U != 0) {
                    lVar3.U = 0L;
                    for (l.b bVar3 : lVar3.u) {
                        if (bVar3.G != 0) {
                            bVar3.G = 0L;
                            bVar3.A = true;
                        }
                    }
                }
            }
            this.D.f27481w.clear();
            this.C.f27389a.e(this.D);
        }
        l lVar4 = this.D;
        DrmInitData drmInitData = lVar4.V;
        DrmInitData drmInitData2 = this.f27436x;
        if (!j0.a(drmInitData, drmInitData2)) {
            lVar4.V = drmInitData2;
            while (true) {
                l.b[] bVarArr2 = lVar4.u;
                if (i10 >= bVarArr2.length) {
                    break;
                }
                if (lVar4.N[i10]) {
                    l.b bVar4 = bVarArr2[i10];
                    bVar4.J = drmInitData2;
                    bVar4.A = true;
                }
                i10++;
            }
        }
        return eVar;
    }
}
