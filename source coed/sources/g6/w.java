package g6;

import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import androidx.appcompat.widget.s0;
import c5.c1;
import c5.m1;
import c5.p0;
import com.applovin.impl.r9;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.metadata.icy.IcyHeaders;
import com.google.android.exoplayer2.source.TrackGroup;
import com.google.android.exoplayer2.source.TrackGroupArray;
import d7.j0;
import j$.util.DesugarCollections;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;
import java.util.UUID;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;

/* JADX INFO: loaded from: classes.dex */
public final class w implements o, l5.j, c7.x.a<a>, c7.x.e, z.c {
    public static final Map<String, String> L;
    public static final Format M;
    public boolean B;
    public boolean C;
    public int D;
    public long F;
    public boolean H;
    public int I;
    public boolean J;
    public boolean K;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Uri f23278a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c7.i f23279b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.e f23280c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final c7.w f23281d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final u.a f23282e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.d.a f23283f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final x f23284g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c7.m f23285h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final long f23286i;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final g6.c f23287k;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public o.a f23292p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public IcyHeaders f23293q;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public boolean f23296t;
    public boolean u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f23297v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public d f23298w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public l5.u f23299x;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f23301z;
    public final c7.x j = new c7.x("ProgressiveMediaPeriod");

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final d7.e f23288l = new d7.e();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final s0 f23289m = new s0(this, 3);

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final com.applovin.impl.adview.r f23290n = new com.applovin.impl.adview.r(this, 8);

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final Handler f23291o = j0.n(null);

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public c[] f23295s = new c[0];

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public z[] f23294r = new z[0];
    public long G = -9223372036854775807L;
    public long E = -1;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public long f23300y = -9223372036854775807L;
    public int A = 1;

    public final class a implements c7.x.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Uri f23302a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final c7.b0 f23303b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final g6.c f23304c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final w f23305d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final d7.e f23306e;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public volatile boolean f23308g;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public long f23310i;
        public c7.l j;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public z f23312l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public boolean f23313m;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final l5.t f23307f = new l5.t();

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f23309h = true;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public long f23311k = -1;

        public a(Uri uri, c7.i iVar, g6.c cVar, w wVar, d7.e eVar) {
            this.f23302a = uri;
            this.f23303b = new c7.b0(iVar);
            this.f23304c = cVar;
            this.f23305d = wVar;
            this.f23306e = eVar;
            k.f23225a.getAndIncrement();
            this.j = c(0L);
        }

        @Override // c7.x.d
        public final void a() throws IOException {
            c7.i jVar;
            int i10;
            int i11 = 0;
            while (i11 == 0 && !this.f23308g) {
                try {
                    long j = this.f23307f.f27363a;
                    c7.l lVarC = c(j);
                    this.j = lVarC;
                    long jM = this.f23303b.m(lVarC);
                    this.f23311k = jM;
                    if (jM != -1) {
                        this.f23311k = jM + j;
                    }
                    w.this.f23293q = IcyHeaders.a(this.f23303b.f5374a.c());
                    c7.b0 b0Var = this.f23303b;
                    IcyHeaders icyHeaders = w.this.f23293q;
                    if (icyHeaders == null || (i10 = icyHeaders.f9583f) == -1) {
                        jVar = b0Var;
                    } else {
                        jVar = new j(b0Var, i10, this);
                        z zVarB = w.this.B(new c(0, true));
                        this.f23312l = zVarB;
                        zVarB.b(w.M);
                    }
                    this.f23304c.a(jVar, this.f23302a, this.f23303b.f5374a.c(), j, this.f23311k, this.f23305d);
                    if (w.this.f23293q != null) {
                        l5.h hVar = this.f23304c.f23175b;
                        if (hVar instanceof r5.d) {
                            ((r5.d) hVar).f32033r = true;
                        }
                    }
                    if (this.f23309h) {
                        g6.c cVar = this.f23304c;
                        long j10 = this.f23310i;
                        l5.h hVar2 = cVar.f23175b;
                        hVar2.getClass();
                        hVar2.b(j, j10);
                        this.f23309h = false;
                    }
                    while (i11 == 0 && !this.f23308g) {
                        try {
                            d7.e eVar = this.f23306e;
                            synchronized (eVar) {
                                while (!eVar.f21482a) {
                                    try {
                                        eVar.wait();
                                    } catch (Throwable th2) {
                                        throw th2;
                                    }
                                }
                            }
                            g6.c cVar2 = this.f23304c;
                            l5.t tVar = this.f23307f;
                            l5.h hVar3 = cVar2.f23175b;
                            hVar3.getClass();
                            l5.e eVar2 = cVar2.f23176c;
                            eVar2.getClass();
                            i11 = hVar3.i(eVar2, tVar);
                            l5.e eVar3 = this.f23304c.f23176c;
                            long j11 = eVar3 != null ? eVar3.f27330d : -1L;
                            if (j11 > w.this.f23286i + j) {
                                this.f23306e.a();
                                w wVar = w.this;
                                wVar.f23291o.post(wVar.f23290n);
                                j = j11;
                            }
                        } catch (InterruptedException unused) {
                            throw new InterruptedIOException();
                        }
                    }
                    if (i11 == 1) {
                        i11 = 0;
                    } else {
                        g6.c cVar3 = this.f23304c;
                        l5.e eVar4 = cVar3.f23176c;
                        if ((eVar4 != null ? eVar4.f27330d : -1L) != -1) {
                            l5.t tVar2 = this.f23307f;
                            l5.e eVar5 = cVar3.f23176c;
                            tVar2.f27363a = eVar5 != null ? eVar5.f27330d : -1L;
                        }
                    }
                    j0.h(this.f23303b);
                } catch (Throwable th3) {
                    if (i11 != 1) {
                        g6.c cVar4 = this.f23304c;
                        l5.e eVar6 = cVar4.f23176c;
                        if ((eVar6 != null ? eVar6.f27330d : -1L) != -1) {
                            l5.t tVar3 = this.f23307f;
                            l5.e eVar7 = cVar4.f23176c;
                            tVar3.f27363a = eVar7 != null ? eVar7.f27330d : -1L;
                        }
                    }
                    j0.h(this.f23303b);
                    throw th3;
                }
            }
        }

        @Override // c7.x.d
        public final void b() {
            this.f23308g = true;
        }

        public final c7.l c(long j) {
            Map map = Collections.EMPTY_MAP;
            Map<String, String> map2 = w.L;
            Uri uri = this.f23302a;
            d7.a.f(uri, "The uri must be set.");
            return new c7.l(uri, 1, null, map2, j, -1L, null, 6);
        }
    }

    public final class b implements a0 {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f23315a;

        public b(int i10) {
            this.f23315a = i10;
        }

        @Override // g6.a0
        public final void a() throws IOException {
            int i10 = this.f23315a;
            w wVar = w.this;
            wVar.f23294r[i10].w();
            c7.x xVar = wVar.j;
            int iB = ((c7.s) wVar.f23281d).b(wVar.A);
            IOException iOException = xVar.f5515c;
            if (iOException != null) {
                throw iOException;
            }
            c7.x.c<? extends c7.x.d> cVar = xVar.f5514b;
            if (cVar != null) {
                if (iB == Integer.MIN_VALUE) {
                    iB = cVar.f5518a;
                }
                IOException iOException2 = cVar.f5522e;
                if (iOException2 != null && cVar.f5523f > iB) {
                    throw iOException2;
                }
            }
        }

        @Override // g6.a0
        public final int b(p0 p0Var, f5.g gVar, int i10) {
            w wVar = w.this;
            if (wVar.D()) {
                return -3;
            }
            int i11 = this.f23315a;
            wVar.z(i11);
            int iZ = wVar.f23294r[i11].z(p0Var, gVar, i10, wVar.J);
            if (iZ == -3) {
                wVar.A(i11);
            }
            return iZ;
        }

        @Override // g6.a0
        public final int e(long j) throws Throwable {
            w wVar = w.this;
            if (wVar.D()) {
                return 0;
            }
            int i10 = this.f23315a;
            wVar.z(i10);
            z zVar = wVar.f23294r[i10];
            int iS = zVar.s(j, wVar.J);
            zVar.F(iS);
            if (iS == 0) {
                wVar.A(i10);
            }
            return iS;
        }

        @Override // g6.a0
        public final boolean isReady() {
            w wVar = w.this;
            return !wVar.D() && wVar.f23294r[this.f23315a].u(wVar.J);
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f23317a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f23318b;

        public c(int i10, boolean z10) {
            this.f23317a = i10;
            this.f23318b = z10;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj == null || c.class != obj.getClass()) {
                return false;
            }
            c cVar = (c) obj;
            return this.f23317a == cVar.f23317a && this.f23318b == cVar.f23318b;
        }

        public final int hashCode() {
            return (this.f23317a * 31) + (this.f23318b ? 1 : 0);
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final TrackGroupArray f23319a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean[] f23320b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean[] f23321c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean[] f23322d;

        public d(TrackGroupArray trackGroupArray, boolean[] zArr) {
            this.f23319a = trackGroupArray;
            this.f23320b = zArr;
            int i10 = trackGroupArray.f9692a;
            this.f23321c = new boolean[i10];
            this.f23322d = new boolean[i10];
        }
    }

    static {
        HashMap map = new HashMap();
        map.put("Icy-MetaData", "1");
        L = DesugarCollections.unmodifiableMap(map);
        Format.b bVar = new Format.b();
        bVar.f9439a = "icy";
        bVar.f9448k = "application/x-icy";
        M = new Format(bVar);
    }

    public w(Uri uri, c7.i iVar, g6.c cVar, com.google.android.exoplayer2.drm.e eVar, com.google.android.exoplayer2.drm.d.a aVar, c7.w wVar, u.a aVar2, x xVar, c7.m mVar, int i10) {
        this.f23278a = uri;
        this.f23279b = iVar;
        this.f23280c = eVar;
        this.f23283f = aVar;
        this.f23281d = wVar;
        this.f23282e = aVar2;
        this.f23284g = xVar;
        this.f23285h = mVar;
        this.f23286i = i10;
        this.f23287k = cVar;
    }

    public final void A(int i10) {
        u();
        boolean[] zArr = this.f23298w.f23320b;
        if (this.H && zArr[i10] && !this.f23294r[i10].u(false)) {
            this.G = 0L;
            this.H = false;
            this.C = true;
            this.F = 0L;
            this.I = 0;
            for (z zVar : this.f23294r) {
                zVar.B(false);
            }
            o.a aVar = this.f23292p;
            aVar.getClass();
            aVar.a(this);
        }
    }

    public final z B(c cVar) {
        int length = this.f23294r.length;
        for (int i10 = 0; i10 < length; i10++) {
            if (cVar.equals(this.f23295s[i10])) {
                return this.f23294r[i10];
            }
        }
        Looper looper = this.f23291o.getLooper();
        looper.getClass();
        com.google.android.exoplayer2.drm.e eVar = this.f23280c;
        eVar.getClass();
        z zVar = new z(this.f23285h, looper, eVar, this.f23283f);
        zVar.f23352g = this;
        int i11 = length + 1;
        c[] cVarArr = (c[]) Arrays.copyOf(this.f23295s, i11);
        cVarArr[length] = cVar;
        int i12 = j0.f21513a;
        this.f23295s = cVarArr;
        z[] zVarArr = (z[]) Arrays.copyOf(this.f23294r, i11);
        zVarArr[length] = zVar;
        this.f23294r = zVarArr;
        return zVar;
    }

    public final void C() {
        a aVar = new a(this.f23278a, this.f23279b, this.f23287k, this, this.f23288l);
        if (this.u) {
            d7.a.d(x());
            long j = this.f23300y;
            if (j != -9223372036854775807L && this.G > j) {
                this.J = true;
                this.G = -9223372036854775807L;
                return;
            }
            l5.u uVar = this.f23299x;
            uVar.getClass();
            long j10 = uVar.g(this.G).f27364a.f27370b;
            long j11 = this.G;
            aVar.f23307f.f27363a = j10;
            aVar.f23310i = j11;
            aVar.f23309h = true;
            aVar.f23313m = false;
            for (z zVar : this.f23294r) {
                zVar.u = this.G;
            }
            this.G = -9223372036854775807L;
        }
        this.I = v();
        this.j.f(aVar, this, ((c7.s) this.f23281d).b(this.A));
        this.f23282e.l(new k(aVar.j), 1, -1, null, 0, null, aVar.f23310i, this.f23300y);
    }

    public final boolean D() {
        return this.C || x();
    }

    @Override // l5.j
    public final void a(l5.u uVar) {
        this.f23291o.post(new r9(1, this, uVar));
    }

    @Override // l5.j
    public final l5.w b(int i10, int i11) {
        return B(new c(i10, false));
    }

    /* JADX WARN: Code duplicated, block: B:24:0x004f  */
    /* JADX WARN: Code duplicated, block: B:26:0x0054 A[LOOP:1: B:25:0x0052->B:26:0x0054, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:29:0x0060  */
    /* JADX WARN: Code duplicated, block: B:31:0x0069 A[LOOP:2: B:30:0x0067->B:31:0x0069, LOOP_END] */
    /* JADX WARN: Instruction removed from duplicated block: B:24:0x004f, please report this as an issue */
    /* JADX WARN: Instruction removed from duplicated block: B:29:0x0060, please report this as an issue */
    @Override // g6.o
    public final long c(long j) {
        c7.x xVar;
        int i10;
        u();
        boolean[] zArr = this.f23298w.f23320b;
        if (!this.f23299x.c()) {
            j = 0;
        }
        this.C = false;
        this.F = j;
        if (x()) {
            this.G = j;
            return j;
        }
        if (this.A == 7) {
            this.H = false;
            this.G = j;
            this.J = false;
            xVar = this.j;
            if (xVar.d()) {
                xVar.f5515c = null;
                for (z zVar : this.f23294r) {
                    zVar.B(false);
                }
                break;
                break;
            }
            for (z zVar2 : this.f23294r) {
                zVar2.i();
            }
            xVar.b();
            return j;
        }
        int length = this.f23294r.length;
        for (int i11 = 0; i11 < length; i11++) {
            if (!this.f23294r[i11].E(j, false) && (zArr[i11] || !this.f23297v)) {
                this.H = false;
                this.G = j;
                this.J = false;
                xVar = this.j;
                if (xVar.d()) {
                    xVar.f5515c = null;
                    while (i10 < r2) {
                        zVar.B(false);
                    }
                    break;
                }
                while (i < r3) {
                    zVar2.i();
                }
                xVar.b();
                return j;
            }
        }
        return j;
    }

    @Override // c7.x.a
    public final c7.x.b d(c7.x.d dVar, long j, long j10, IOException iOException, int i10) {
        c7.x.b bVar;
        l5.u uVar;
        a aVar = (a) dVar;
        if (this.E == -1) {
            this.E = aVar.f23311k;
        }
        c7.b0 b0Var = aVar.f23303b;
        Uri uri = b0Var.f5376c;
        k kVar = new k(b0Var.f5377d);
        UUID uuid = c5.f.f4985a;
        c7.w wVar = this.f23281d;
        ((c7.s) wVar).getClass();
        long jMin = ((iOException instanceof c1) || (iOException instanceof FileNotFoundException) || (iOException instanceof c7.u.a) || (iOException instanceof c7.x.g)) ? -9223372036854775807L : Math.min((i10 - 1) * 1000, 5000);
        if (jMin == -9223372036854775807L) {
            bVar = c7.x.f5512f;
        } else {
            int iV = v();
            int i11 = iV > this.I ? 1 : 0;
            if (this.E != -1 || ((uVar = this.f23299x) != null && uVar.d() != -9223372036854775807L)) {
                this.I = iV;
            } else if (!this.u || D()) {
                this.C = this.u;
                this.F = 0L;
                this.I = 0;
                for (z zVar : this.f23294r) {
                    zVar.B(false);
                }
                aVar.f23307f.f27363a = 0L;
                aVar.f23310i = 0L;
                aVar.f23309h = true;
                aVar.f23313m = false;
            } else {
                this.H = true;
                bVar = c7.x.f5511e;
            }
            bVar = new c7.x.b(i11, jMin);
        }
        c7.x.b bVar2 = bVar;
        boolean zA = bVar2.a();
        this.f23282e.i(kVar, 1, -1, null, 0, null, aVar.f23310i, this.f23300y, iOException, !zA);
        if (!zA) {
            wVar.getClass();
        }
        return bVar2;
    }

    @Override // l5.j
    public final void e() {
        this.f23296t = true;
        this.f23291o.post(this.f23289m);
    }

    @Override // g6.o
    public final long f(long j, m1 m1Var) {
        u();
        if (!this.f23299x.c()) {
            return 0L;
        }
        l5.u.a aVarG = this.f23299x.g(j);
        return m1Var.a(j, aVarG.f27364a.f27369a, aVarG.f27365b.f27369a);
    }

    @Override // g6.b0
    public final long g() {
        long jW;
        boolean z10;
        u();
        boolean[] zArr = this.f23298w.f23320b;
        if (this.J) {
            return Long.MIN_VALUE;
        }
        if (x()) {
            return this.G;
        }
        if (this.f23297v) {
            int length = this.f23294r.length;
            jW = Long.MAX_VALUE;
            for (int i10 = 0; i10 < length; i10++) {
                if (zArr[i10]) {
                    z zVar = this.f23294r[i10];
                    synchronized (zVar) {
                        z10 = zVar.f23367x;
                    }
                    if (!z10) {
                        jW = Math.min(jW, this.f23294r[i10].n());
                    }
                }
            }
        } else {
            jW = Long.MAX_VALUE;
        }
        if (jW == Long.MAX_VALUE) {
            jW = w();
        }
        return jW == Long.MIN_VALUE ? this.F : jW;
    }

    @Override // g6.o
    public final void h(o.a aVar, long j) {
        this.f23292p = aVar;
        this.f23288l.b();
        C();
    }

    @Override // g6.b0
    public final long i() {
        if (this.D == 0) {
            return Long.MIN_VALUE;
        }
        return g();
    }

    @Override // g6.b0
    public final boolean isLoading() {
        boolean z10;
        if (!this.j.d()) {
            return false;
        }
        d7.e eVar = this.f23288l;
        synchronized (eVar) {
            z10 = eVar.f21482a;
        }
        return z10;
    }

    @Override // c7.x.e
    public final void j() {
        for (z zVar : this.f23294r) {
            zVar.A();
        }
        g6.c cVar = this.f23287k;
        l5.h hVar = cVar.f23175b;
        if (hVar != null) {
            hVar.release();
            cVar.f23175b = null;
        }
        cVar.f23176c = null;
    }

    @Override // g6.o
    public final long k() {
        if (!this.C) {
            return -9223372036854775807L;
        }
        if (!this.J && v() <= this.I) {
            return -9223372036854775807L;
        }
        this.C = false;
        return this.F;
    }

    @Override // g6.o
    public final long l(com.google.android.exoplayer2.trackselection.b[] bVarArr, boolean[] zArr, a0[] a0VarArr, boolean[] zArr2, long j) {
        com.google.android.exoplayer2.trackselection.b bVar;
        u();
        d dVar = this.f23298w;
        TrackGroupArray trackGroupArray = dVar.f23319a;
        boolean[] zArr3 = dVar.f23321c;
        int i10 = this.D;
        int i11 = 0;
        for (int i12 = 0; i12 < bVarArr.length; i12++) {
            a0 a0Var = a0VarArr[i12];
            if (a0Var != null && (bVarArr[i12] == null || !zArr[i12])) {
                int i13 = ((b) a0Var).f23315a;
                d7.a.d(zArr3[i13]);
                this.D--;
                zArr3[i13] = false;
                a0VarArr[i12] = null;
            }
        }
        boolean z10 = !this.B ? j == 0 : i10 != 0;
        for (int i14 = 0; i14 < bVarArr.length; i14++) {
            if (a0VarArr[i14] == null && (bVar = bVarArr[i14]) != null) {
                d7.a.d(bVar.length() == 1);
                d7.a.d(bVar.e(0) == 0);
                int iA = trackGroupArray.a(bVar.i());
                d7.a.d(!zArr3[iA]);
                this.D++;
                zArr3[iA] = true;
                a0VarArr[i14] = new b(iA);
                zArr2[i14] = true;
                if (!z10) {
                    z zVar = this.f23294r[iA];
                    z10 = (zVar.E(j, true) || zVar.q() == 0) ? false : true;
                }
            }
        }
        if (this.D == 0) {
            this.H = false;
            this.C = false;
            c7.x xVar = this.j;
            if (xVar.d()) {
                z[] zVarArr = this.f23294r;
                int length = zVarArr.length;
                while (i11 < length) {
                    zVarArr[i11].i();
                    i11++;
                }
                xVar.b();
            } else {
                for (z zVar2 : this.f23294r) {
                    zVar2.B(false);
                }
            }
        } else if (z10) {
            j = c(j);
            while (i11 < a0VarArr.length) {
                if (a0VarArr[i11] != null) {
                    zArr2[i11] = true;
                }
                i11++;
            }
        }
        this.B = true;
        return j;
    }

    @Override // c7.x.a
    public final void m(c7.x.d dVar, long j, long j10, boolean z10) {
        a aVar = (a) dVar;
        c7.b0 b0Var = aVar.f23303b;
        Uri uri = b0Var.f5376c;
        k kVar = new k(b0Var.f5377d);
        this.f23281d.getClass();
        this.f23282e.d(kVar, 1, -1, null, 0, null, aVar.f23310i, this.f23300y);
        if (z10) {
            return;
        }
        if (this.E == -1) {
            this.E = aVar.f23311k;
        }
        for (z zVar : this.f23294r) {
            zVar.B(false);
        }
        if (this.D > 0) {
            o.a aVar2 = this.f23292p;
            aVar2.getClass();
            aVar2.a(this);
        }
    }

    @Override // g6.o
    public final void n() throws IOException {
        int iB = ((c7.s) this.f23281d).b(this.A);
        c7.x xVar = this.j;
        IOException iOException = xVar.f5515c;
        if (iOException != null) {
            throw iOException;
        }
        c7.x.c<? extends c7.x.d> cVar = xVar.f5514b;
        if (cVar != null) {
            if (iB == Integer.MIN_VALUE) {
                iB = cVar.f5518a;
            }
            IOException iOException2 = cVar.f5522e;
            if (iOException2 != null && cVar.f5523f > iB) {
                throw iOException2;
            }
        }
        if (this.J && !this.u) {
            throw c1.a(null, "Loading finished before preparation is complete.");
        }
    }

    @Override // g6.b0
    public final boolean o(long j) {
        if (this.J) {
            return false;
        }
        c7.x xVar = this.j;
        if (xVar.c() || this.H) {
            return false;
        }
        if (this.u && this.D == 0) {
            return false;
        }
        boolean zB = this.f23288l.b();
        if (xVar.d()) {
            return zB;
        }
        C();
        return true;
    }

    @Override // c7.x.a
    public final void p(c7.x.d dVar, long j, long j10) {
        l5.u uVar;
        a aVar = (a) dVar;
        if (this.f23300y == -9223372036854775807L && (uVar = this.f23299x) != null) {
            boolean zC = uVar.c();
            long jW = w();
            long j11 = jW == Long.MIN_VALUE ? 0L : jW + 10000;
            this.f23300y = j11;
            this.f23284g.w(j11, zC, this.f23301z);
        }
        c7.b0 b0Var = aVar.f23303b;
        Uri uri = b0Var.f5376c;
        k kVar = new k(b0Var.f5377d);
        this.f23281d.getClass();
        this.f23282e.g(kVar, 1, -1, null, 0, null, aVar.f23310i, this.f23300y);
        if (this.E == -1) {
            this.E = aVar.f23311k;
        }
        this.J = true;
        o.a aVar2 = this.f23292p;
        aVar2.getClass();
        aVar2.a(this);
    }

    @Override // g6.o
    public final TrackGroupArray q() {
        u();
        return this.f23298w.f23319a;
    }

    @Override // g6.z.c
    public final void r() {
        this.f23291o.post(this.f23289m);
    }

    @Override // g6.o
    public final void s(long j, boolean z10) throws Throwable {
        u();
        if (x()) {
            return;
        }
        boolean[] zArr = this.f23298w.f23321c;
        int length = this.f23294r.length;
        for (int i10 = 0; i10 < length; i10++) {
            this.f23294r[i10].h(j, z10, zArr[i10]);
        }
    }

    @Override // g6.b0
    public final void t(long j) {
    }

    @EnsuresNonNull({"trackState", "seekMap"})
    public final void u() {
        d7.a.d(this.u);
        this.f23298w.getClass();
        this.f23299x.getClass();
    }

    public final int v() {
        int i10 = 0;
        for (z zVar : this.f23294r) {
            i10 += zVar.f23362r + zVar.f23361q;
        }
        return i10;
    }

    public final long w() {
        long jMax = Long.MIN_VALUE;
        for (z zVar : this.f23294r) {
            jMax = Math.max(jMax, zVar.n());
        }
        return jMax;
    }

    public final boolean x() {
        return this.G != -9223372036854775807L;
    }

    public final void y() {
        Metadata metadata;
        if (this.K || this.u || !this.f23296t || this.f23299x == null) {
            return;
        }
        for (z zVar : this.f23294r) {
            if (zVar.t() == null) {
                return;
            }
        }
        d7.e eVar = this.f23288l;
        synchronized (eVar) {
            eVar.f21482a = false;
        }
        int length = this.f23294r.length;
        TrackGroup[] trackGroupArr = new TrackGroup[length];
        boolean[] zArr = new boolean[length];
        for (int i10 = 0; i10 < length; i10++) {
            Format formatT = this.f23294r[i10].t();
            formatT.getClass();
            String str = formatT.f9425l;
            boolean zJ = d7.s.j(str);
            boolean z10 = zJ || d7.s.l(str);
            zArr[i10] = z10;
            this.f23297v = z10 | this.f23297v;
            IcyHeaders icyHeaders = this.f23293q;
            if (icyHeaders != null) {
                int i11 = icyHeaders.f9578a;
                if (zJ || this.f23295s[i10].f23318b) {
                    Metadata metadata2 = formatT.j;
                    if (metadata2 == null) {
                        metadata = new Metadata(icyHeaders);
                    } else {
                        Metadata.Entry[] entryArr = metadata2.f9548a;
                        int i12 = j0.f21513a;
                        Object[] objArrCopyOf = Arrays.copyOf(entryArr, entryArr.length + 1);
                        System.arraycopy(new Metadata.Entry[]{icyHeaders}, 0, objArrCopyOf, entryArr.length, 1);
                        metadata = new Metadata((Metadata.Entry[]) objArrCopyOf);
                    }
                    Format.b bVarA = formatT.a();
                    bVarA.f9447i = metadata;
                    formatT = new Format(bVarA);
                }
                if (zJ && formatT.f9420f == -1 && formatT.f9421g == -1 && i11 != -1) {
                    Format.b bVarA2 = formatT.a();
                    bVarA2.f9444f = i11;
                    formatT = new Format(bVarA2);
                }
            }
            Class<? extends h5.i> clsC = this.f23280c.c(formatT);
            Format.b bVarA3 = formatT.a();
            bVarA3.D = clsC;
            trackGroupArr[i10] = new TrackGroup(new Format(bVarA3));
        }
        this.f23298w = new d(new TrackGroupArray(trackGroupArr), zArr);
        this.u = true;
        o.a aVar = this.f23292p;
        aVar.getClass();
        aVar.e(this);
    }

    public final void z(int i10) {
        u();
        d dVar = this.f23298w;
        boolean[] zArr = dVar.f23322d;
        if (zArr[i10]) {
            return;
        }
        Format format = dVar.f23319a.f9693b[i10].f9689b[0];
        this.f23282e.b(d7.s.h(format.f9425l), format, 0, null, this.F);
        zArr[i10] = true;
    }
}
