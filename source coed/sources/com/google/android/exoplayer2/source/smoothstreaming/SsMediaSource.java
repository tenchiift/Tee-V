package com.google.android.exoplayer2.source.smoothstreaming;

import a1.h;
import android.net.Uri;
import android.os.Handler;
import android.os.SystemClock;
import c5.c1;
import c5.n0;
import c5.t0;
import c7.b0;
import c7.c0;
import c7.i;
import c7.m;
import c7.s;
import c7.w;
import c7.x;
import c7.y;
import c7.z;
import cd.f;
import com.applovin.impl.adview.p;
import com.google.android.exoplayer2.drm.d;
import com.google.android.exoplayer2.drm.e;
import com.google.android.exoplayer2.offline.StreamKey;
import com.unity3d.services.core.di.ServiceProvider;
import d7.j0;
import g6.d0;
import g6.k;
import g6.o;
import g6.q;
import g6.u;
import g6.v;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.regex.Matcher;
import pg.l;

/* JADX INFO: loaded from: classes.dex */
public final class SsMediaSource extends g6.a implements x.a<z<q6.a>> {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f9942g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final Uri f9943h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final t0 f9944i;
    public final i.a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final a.C0088a f9945k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final h f9946l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final e f9947m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final w f9948n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final long f9949o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final u.a f9950p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public final z.a<? extends q6.a> f9951q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final ArrayList<c> f9952r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public i f9953s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public x f9954t;
    public y u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public c0 f9955v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public long f9956w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public q6.a f9957x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public Handler f9958y;

    public static final class Factory implements v {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final a.C0088a f9959a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final i.a f9960b;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public l f9965g;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public h5.e f9962d = new h5.c();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final s f9963e = new s();

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final long f9964f = 30000;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final h f9961c = new h();

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final List<StreamKey> f9966h = Collections.EMPTY_LIST;

        public Factory(i.a aVar) {
            this.f9959a = new a.C0088a(aVar);
            this.f9960b = aVar;
        }
    }

    static {
        n0.a("goog.exo.smoothstreaming");
    }

    public SsMediaSource(t0 t0Var, i.a aVar, z.a aVar2, a.C0088a c0088a, h hVar, e eVar, s sVar, long j) {
        this.f9944i = t0Var;
        t0.f fVar = t0Var.f5244b;
        fVar.getClass();
        Uri uriWithAppendedPath = fVar.f5267a;
        this.f9957x = null;
        if (uriWithAppendedPath.equals(Uri.EMPTY)) {
            uriWithAppendedPath = null;
        } else {
            int i10 = j0.f21513a;
            String path = uriWithAppendedPath.getPath();
            if (path != null) {
                Matcher matcher = j0.f21521i.matcher(f.u(path));
                if (matcher.matches() && matcher.group(1) == null) {
                    uriWithAppendedPath = Uri.withAppendedPath(uriWithAppendedPath, "Manifest");
                }
            }
        }
        this.f9943h = uriWithAppendedPath;
        this.j = aVar;
        this.f9951q = aVar2;
        this.f9945k = c0088a;
        this.f9946l = hVar;
        this.f9947m = eVar;
        this.f9948n = sVar;
        this.f9949o = j;
        this.f9950p = o(null);
        this.f9942g = false;
        this.f9952r = new ArrayList<>();
    }

    @Override // g6.q
    public final t0 c() {
        return this.f9944i;
    }

    @Override // c7.x.a
    public final x.b d(x.d dVar, long j, long j10, IOException iOException, int i10) {
        z zVar = (z) dVar;
        long j11 = zVar.f5528a;
        b0 b0Var = zVar.f5531d;
        Uri uri = b0Var.f5376c;
        k kVar = new k(b0Var.f5377d);
        int i11 = zVar.f5530c;
        w wVar = this.f9948n;
        ((s) wVar).getClass();
        long jMin = ((iOException instanceof c1) || (iOException instanceof FileNotFoundException) || (iOException instanceof c7.u.a) || (iOException instanceof x.g)) ? -9223372036854775807L : Math.min((i10 - 1) * 1000, 5000);
        x.b bVar = jMin == -9223372036854775807L ? x.f5512f : new x.b(0, jMin);
        boolean zA = bVar.a();
        this.f9950p.j(kVar, i11, iOException, !zA);
        if (!zA) {
            wVar.getClass();
        }
        return bVar;
    }

    @Override // g6.q
    public final void k() throws IOException {
        this.u.a();
    }

    @Override // g6.q
    public final void l(o oVar) {
        c cVar = (c) oVar;
        for (i6.h<b> hVar : cVar.f9988m) {
            hVar.z(null);
        }
        cVar.f9986k = null;
        this.f9952r.remove(oVar);
    }

    @Override // c7.x.a
    public final void m(x.d dVar, long j, long j10, boolean z10) {
        z zVar = (z) dVar;
        long j11 = zVar.f5528a;
        b0 b0Var = zVar.f5531d;
        Uri uri = b0Var.f5376c;
        k kVar = new k(b0Var.f5377d);
        this.f9948n.getClass();
        this.f9950p.d(kVar, zVar.f5530c, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
    }

    @Override // g6.q
    public final o n(q.a aVar, m mVar, long j) {
        u.a aVarO = o(aVar);
        d.a aVar2 = new d.a(this.f23171d.f9530c, 0, aVar);
        c cVar = new c(this.f9957x, this.f9945k, this.f9955v, this.f9946l, this.f9947m, aVar2, this.f9948n, aVarO, this.u, mVar);
        this.f9952r.add(cVar);
        return cVar;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // c7.x.a
    public final void p(x.d dVar, long j, long j10) {
        z zVar = (z) dVar;
        long j11 = zVar.f5528a;
        b0 b0Var = zVar.f5531d;
        Uri uri = b0Var.f5376c;
        k kVar = new k(b0Var.f5377d);
        this.f9948n.getClass();
        this.f9950p.f(kVar, zVar.f5530c);
        this.f9957x = (q6.a) zVar.f5533f;
        this.f9956w = j - j10;
        v();
        if (this.f9957x.f31380d) {
            this.f9958y.postDelayed(new p(this, 4), Math.max(0L, (this.f9956w + ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT) - SystemClock.elapsedRealtime()));
        }
    }

    @Override // g6.a
    public final void s(c0 c0Var) {
        this.f9955v = c0Var;
        this.f9947m.j();
        if (this.f9942g) {
            this.u = new y.a();
            v();
            return;
        }
        this.f9953s = this.j.a();
        x xVar = new x("SsMediaSource");
        this.f9954t = xVar;
        this.u = xVar;
        this.f9958y = j0.n(null);
        w();
    }

    @Override // g6.a
    public final void u() {
        this.f9957x = this.f9942g ? this.f9957x : null;
        this.f9953s = null;
        this.f9956w = 0L;
        x xVar = this.f9954t;
        if (xVar != null) {
            xVar.e(null);
            this.f9954t = null;
        }
        Handler handler = this.f9958y;
        if (handler != null) {
            handler.removeCallbacksAndMessages(null);
            this.f9958y = null;
        }
        this.f9947m.release();
    }

    public final void v() {
        d0 d0Var;
        int i10 = 0;
        while (true) {
            ArrayList<c> arrayList = this.f9952r;
            if (i10 >= arrayList.size()) {
                break;
            }
            c cVar = arrayList.get(i10);
            q6.a aVar = this.f9957x;
            cVar.f9987l = aVar;
            for (i6.h<b> hVar : cVar.f9988m) {
                ((b) hVar.f24379e).e(aVar);
            }
            cVar.f9986k.a(cVar);
            i10++;
        }
        long jMax = Long.MIN_VALUE;
        long jMax2 = Long.MAX_VALUE;
        for (q6.a.b bVar : this.f9957x.f31382f) {
            int i11 = bVar.f31397k;
            long[] jArr = bVar.f31401o;
            if (i11 > 0) {
                jMax2 = Math.min(jMax2, jArr[0]);
                int i12 = bVar.f31397k - 1;
                jMax = Math.max(jMax, bVar.b(i12) + jArr[i12]);
            }
        }
        if (jMax2 == Long.MAX_VALUE) {
            long j = this.f9957x.f31380d ? -9223372036854775807L : 0L;
            q6.a aVar2 = this.f9957x;
            boolean z10 = aVar2.f31380d;
            d0Var = new d0(j, 0L, 0L, 0L, true, z10, z10, aVar2, this.f9944i);
        } else {
            q6.a aVar3 = this.f9957x;
            if (aVar3.f31380d) {
                long j10 = aVar3.f31384h;
                if (j10 != -9223372036854775807L && j10 > 0) {
                    jMax2 = Math.max(jMax2, jMax - j10);
                }
                long j11 = jMax2;
                long j12 = jMax - j11;
                long jB = j12 - c5.f.b(this.f9949o);
                if (jB < 5000000) {
                    jB = Math.min(5000000L, j12 / 2);
                }
                d0Var = new d0(-9223372036854775807L, j12, j11, jB, true, true, true, this.f9957x, this.f9944i);
            } else {
                long j13 = aVar3.f31383g;
                if (j13 == -9223372036854775807L) {
                    j13 = jMax - jMax2;
                }
                long j14 = j13;
                long j15 = jMax2;
                d0Var = new d0(-9223372036854775807L, -9223372036854775807L, j15 + j14, j14, j15, 0L, true, false, false, this.f9957x, this.f9944i, null);
            }
        }
        t(d0Var);
    }

    public final void w() {
        if (this.f9954t.c()) {
            return;
        }
        z zVar = new z(this.f9953s, this.f9943h, 4, this.f9951q);
        x xVar = this.f9954t;
        s sVar = (s) this.f9948n;
        int i10 = zVar.f5530c;
        xVar.f(zVar, this, sVar.b(i10));
        this.f9950p.l(new k(zVar.f5529b), i10, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
    }
}
