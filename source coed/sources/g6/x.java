package g6;

import c5.q1;
import c5.t0;

/* JADX INFO: loaded from: classes.dex */
public final class x extends g6.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final t0 f23323g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final t0.f f23324h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final c7.i.a f23325i;
    public final c5.b0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final com.google.android.exoplayer2.drm.e f23326k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final c7.w f23327l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f23328m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f23329n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f23330o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f23331p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f23332q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public c7.c0 f23333r;

    public class a extends i {
        @Override // g6.i, c5.q1
        public final q1.b f(int i10, q1.b bVar, boolean z10) {
            super.f(i10, bVar, z10);
            bVar.f5219f = true;
            return bVar;
        }

        @Override // g6.i, c5.q1
        public final q1.c m(int i10, q1.c cVar, long j) {
            super.m(i10, cVar, j);
            cVar.f5233l = true;
            return cVar;
        }
    }

    public static final class b implements v {
    }

    public x(t0 t0Var, c7.i.a aVar, c5.b0 b0Var, com.google.android.exoplayer2.drm.e eVar, c7.s sVar, int i10) {
        t0.f fVar = t0Var.f5244b;
        fVar.getClass();
        this.f23324h = fVar;
        this.f23323g = t0Var;
        this.f23325i = aVar;
        this.j = b0Var;
        this.f23326k = eVar;
        this.f23327l = sVar;
        this.f23328m = i10;
        this.f23329n = true;
        this.f23330o = -9223372036854775807L;
    }

    @Override // g6.q
    public final t0 c() {
        return this.f23323g;
    }

    @Override // g6.q
    public final void k() {
    }

    @Override // g6.q
    public final void l(o oVar) {
        w wVar = (w) oVar;
        if (wVar.u) {
            for (z zVar : wVar.f23294r) {
                zVar.i();
                com.google.android.exoplayer2.drm.c cVar = zVar.f23354i;
                if (cVar != null) {
                    cVar.b(zVar.f23350e);
                    zVar.f23354i = null;
                    zVar.f23353h = null;
                }
            }
        }
        wVar.j.e(wVar);
        wVar.f23291o.removeCallbacksAndMessages(null);
        wVar.f23292p = null;
        wVar.K = true;
    }

    @Override // g6.q
    public final o n(q.a aVar, c7.m mVar, long j) {
        c7.i iVarA = this.f23325i.a();
        c7.c0 c0Var = this.f23333r;
        if (c0Var != null) {
            iVarA.h(c0Var);
        }
        return new w(this.f23324h.f5267a, iVarA, new c((l5.l) this.j.f4923a), this.f23326k, new com.google.android.exoplayer2.drm.d.a(this.f23171d.f9530c, 0, aVar), this.f23327l, o(aVar), this, mVar, this.f23328m);
    }

    @Override // g6.a
    public final void s(c7.c0 c0Var) {
        this.f23333r = c0Var;
        this.f23326k.j();
        v();
    }

    @Override // g6.a
    public final void u() {
        this.f23326k.release();
    }

    public final void v() {
        q1 d0Var = new d0(this.f23330o, this.f23331p, this.f23332q, this.f23323g);
        if (this.f23329n) {
            d0Var = new a(d0Var);
        }
        t(d0Var);
    }

    public final void w(long j, boolean z10, boolean z11) {
        if (j == -9223372036854775807L) {
            j = this.f23330o;
        }
        if (!this.f23329n && this.f23330o == j && this.f23331p == z10 && this.f23332q == z11) {
            return;
        }
        this.f23330o = j;
        this.f23331p = z10;
        this.f23332q = z11;
        this.f23329n = false;
        v();
    }
}
