package com.google.android.exoplayer2.source.hls;

import android.net.Uri;
import c5.f;
import c5.n0;
import c5.t0;
import c7.c0;
import c7.i;
import c7.m;
import c7.s;
import c7.w;
import c7.x;
import c7.z;
import com.google.android.exoplayer2.drm.d;
import com.google.android.exoplayer2.drm.e;
import com.google.android.exoplayer2.offline.StreamKey;
import d7.j0;
import g6.a;
import g6.d0;
import g6.k;
import g6.o;
import g6.q;
import g6.u;
import g6.v;
import java.io.IOException;
import java.util.Collections;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import l6.c;
import l6.h;
import l6.j;
import l6.l;
import m6.b;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class HlsMediaSource extends a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final h f9803g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final t0.f f9804h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c f9805i;
    public final a1.h j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final e f9806k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final w f9807l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f9808m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final b f9809n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final long f9810o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public final t0 f9811p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public t0.e f9812q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public c0 f9813r;

    public static final class Factory implements v {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final c f9814a;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public h5.e f9819f = new h5.c();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final m6.a f9816c = new m6.a();

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final a0.a f9817d = b.f28133o;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public h f9815b = h.f27423a;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final s f9820g = new s();

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final a1.h f9818e = new a1.h();

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final int f9821h = 1;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final List<StreamKey> f9822i = Collections.EMPTY_LIST;
        public final long j = -9223372036854775807L;

        public Factory(i.a aVar) {
            this.f9814a = new c(aVar);
        }
    }

    static {
        n0.a("goog.exo.hls");
    }

    public HlsMediaSource(t0 t0Var, c cVar, h hVar, a1.h hVar2, e eVar, s sVar, b bVar, long j, int i10) {
        t0.f fVar = t0Var.f5244b;
        fVar.getClass();
        this.f9804h = fVar;
        this.f9811p = t0Var;
        this.f9812q = t0Var.f5245c;
        this.f9805i = cVar;
        this.f9803g = hVar;
        this.j = hVar2;
        this.f9806k = eVar;
        this.f9807l = sVar;
        this.f9809n = bVar;
        this.f9810o = j;
        this.f9808m = i10;
    }

    public static m6.e.a v(long j, List list) {
        m6.e.a aVar = null;
        for (int i10 = 0; i10 < list.size(); i10++) {
            m6.e.a aVar2 = (m6.e.a) list.get(i10);
            long j10 = aVar2.f28206e;
            if (j10 > j || !aVar2.f28196l) {
                if (j10 > j) {
                    break;
                }
            } else {
                aVar = aVar2;
            }
        }
        return aVar;
    }

    @Override // g6.q
    public final t0 c() {
        return this.f9811p;
    }

    @Override // g6.q
    public final void k() throws IOException {
        b bVar = this.f9809n;
        x xVar = bVar.f28140g;
        if (xVar != null) {
            xVar.a();
        }
        Uri uri = bVar.f28143k;
        if (uri != null) {
            bVar.b(uri);
        }
    }

    @Override // g6.q
    public final void l(o oVar) {
        j jVar = (j) oVar;
        jVar.f27440b.a(jVar);
        for (l lVar : jVar.f27454q) {
            if (lVar.C) {
                for (l.b bVar : lVar.u) {
                    bVar.i();
                    com.google.android.exoplayer2.drm.c cVar = bVar.f23354i;
                    if (cVar != null) {
                        cVar.b(bVar.f23350e);
                        bVar.f23354i = null;
                        bVar.f23353h = null;
                    }
                }
            }
            lVar.f27469i.e(lVar);
            lVar.f27476q.removeCallbacksAndMessages(null);
            lVar.G = true;
            lVar.f27477r.clear();
        }
        jVar.f27451n = null;
    }

    @Override // g6.q
    public final o n(q.a aVar, m mVar, long j) {
        u.a aVarO = o(aVar);
        d.a aVar2 = new d.a(this.f23171d.f9530c, 0, aVar);
        return new j(this.f9803g, this.f9809n, this.f9805i, this.f9813r, this.f9806k, aVar2, this.f9807l, aVarO, mVar, this.j, this.f9808m);
    }

    @Override // g6.a
    public final void s(c0 c0Var) {
        this.f9813r = c0Var;
        this.f9806k.j();
        u.a aVarO = o(null);
        Uri uri = this.f9804h.f5267a;
        b bVar = this.f9809n;
        bVar.getClass();
        bVar.f28141h = j0.n(null);
        bVar.f28139f = aVarO;
        bVar.f28142i = this;
        z zVar = new z(bVar.f28134a.f27392a.a(), uri, 4, bVar.f28135b.b());
        d7.a.d(bVar.f28140g == null);
        x xVar = new x("DefaultHlsPlaylistTracker:MasterPlaylist");
        bVar.f28140g = xVar;
        s sVar = (s) bVar.f28136c;
        int i10 = zVar.f5530c;
        xVar.f(zVar, bVar, sVar.b(i10));
        aVarO.l(new k(zVar.f5529b), i10, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
    }

    @Override // g6.a
    public final void u() {
        b bVar = this.f9809n;
        bVar.f28143k = null;
        bVar.f28144l = null;
        bVar.j = null;
        bVar.f28146n = -9223372036854775807L;
        bVar.f28140g.e(null);
        bVar.f28140g = null;
        HashMap<Uri, b.C0276b> map = bVar.f28137d;
        Iterator<b.C0276b> it = map.values().iterator();
        while (it.hasNext()) {
            it.next().f28149b.e(null);
        }
        bVar.f28141h.removeCallbacksAndMessages(null);
        bVar.f28141h = null;
        map.clear();
        this.f9806k.release();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public final void w(m6.e eVar) {
        long j;
        d0 d0Var;
        long j10;
        long jB;
        long j11;
        boolean z10 = eVar.f28190p;
        boolean z11 = eVar.f28182g;
        r rVar = eVar.f28192r;
        long j12 = eVar.u;
        long jB2 = eVar.f28180e;
        int i10 = eVar.f28179d;
        long j13 = eVar.f28183h;
        long jC = z10 ? f.c(j13) : -9223372036854775807L;
        long j14 = (i10 == 2 || i10 == 1) ? jC : -9223372036854775807L;
        b bVar = this.f9809n;
        bVar.j.getClass();
        d7.j jVar = new d7.j();
        long j15 = 0;
        if (bVar.f28145m) {
            long j16 = j13 - bVar.f28146n;
            boolean z12 = eVar.f28189o;
            long j17 = z12 ? j16 + j12 : -9223372036854775807L;
            long jB3 = eVar.f28190p ? f.b(j0.u(this.f9810o)) - (j13 + j12) : 0L;
            long j18 = this.f9812q.f5262a;
            if (j18 != -9223372036854775807L) {
                jB = f.b(j18);
                z12 = z12;
            } else {
                m6.e.C0277e c0277e = eVar.f28195v;
                if (jB2 != -9223372036854775807L) {
                    j10 = j12 - jB2;
                } else {
                    long j19 = c0277e.f28215d;
                    if (j19 == -9223372036854775807L || eVar.f28188n == -9223372036854775807L) {
                        long j20 = c0277e.f28214c;
                        j10 = j20 != -9223372036854775807L ? j20 : eVar.f28187m * 3;
                    } else {
                        j10 = j19;
                    }
                }
                jB = j10 + jB3;
            }
            long j21 = j12 + jB3;
            long jC2 = f.c(j0.l(jB, jB3, j21));
            if (jC2 != this.f9812q.f5262a) {
                t0.b bVarA = this.f9811p.a();
                bVarA.j = jC2;
                this.f9812q = bVarA.a().f5245c;
            }
            if (jB2 == -9223372036854775807L) {
                jB2 = j21 - f.b(this.f9812q.f5262a);
            }
            if (z11) {
                j15 = jB2;
            } else {
                m6.e.a aVarV = v(jB2, eVar.f28193s);
                if (aVarV != null) {
                    j11 = aVarV.f28206e;
                } else if (!rVar.isEmpty()) {
                    m6.e.c cVar = (m6.e.c) rVar.get(j0.e(rVar, Long.valueOf(jB2), true));
                    m6.e.a aVarV2 = v(jB2, cVar.f28201m);
                    j11 = aVarV2 != null ? aVarV2.f28206e : cVar.f28206e;
                }
                j15 = j11;
            }
            d0Var = new d0(j14, jC, j17, eVar.u, j16, j15, true, !z12, i10 == 2 && eVar.f28181f, jVar, this.f9811p, this.f9812q);
        } else {
            if (jB2 == -9223372036854775807L || rVar.isEmpty()) {
                j = 0;
            } else {
                if (!z11 && jB2 != j12) {
                    jB2 = ((m6.e.c) rVar.get(j0.e(rVar, Long.valueOf(jB2), true))).f28206e;
                }
                j = jB2;
            }
            long j22 = eVar.u;
            d0Var = new d0(j14, jC, j22, j22, 0L, j, true, false, true, jVar, this.f9811p, null);
        }
        t(d0Var);
    }
}
