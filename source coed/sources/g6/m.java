package g6;

import android.util.Pair;
import c5.q1;
import c5.t0;
import d7.j0;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;

/* JADX INFO: loaded from: classes.dex */
public final class m extends f<Void> {
    public final q j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f23234k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final q1.c f23235l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final q1.b f23236m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public a f23237n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public l f23238o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f23239p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f23240q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f23241r;

    public static final class a extends i {

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public static final Object f23242e = new Object();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Object f23243c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final Object f23244d;

        public a(q1 q1Var, Object obj, Object obj2) {
            super(q1Var);
            this.f23243c = obj;
            this.f23244d = obj2;
        }

        @Override // g6.i, c5.q1
        public final int b(Object obj) {
            Object obj2;
            if (f23242e.equals(obj) && (obj2 = this.f23244d) != null) {
                obj = obj2;
            }
            return this.f23219b.b(obj);
        }

        @Override // g6.i, c5.q1
        public final q1.b f(int i10, q1.b bVar, boolean z10) {
            this.f23219b.f(i10, bVar, z10);
            if (j0.a(bVar.f5215b, this.f23244d) && z10) {
                bVar.f5215b = f23242e;
            }
            return bVar;
        }

        @Override // g6.i, c5.q1
        public final Object l(int i10) {
            Object objL = this.f23219b.l(i10);
            return j0.a(objL, this.f23244d) ? f23242e : objL;
        }

        @Override // g6.i, c5.q1
        public final q1.c m(int i10, q1.c cVar, long j) {
            this.f23219b.m(i10, cVar, j);
            if (j0.a(cVar.f5223a, this.f23243c)) {
                cVar.f5223a = q1.c.f5221r;
            }
            return cVar;
        }
    }

    public static final class b extends q1 {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final t0 f23245b;

        public b(t0 t0Var) {
            this.f23245b = t0Var;
        }

        @Override // c5.q1
        public final int b(Object obj) {
            return obj == a.f23242e ? 0 : -1;
        }

        @Override // c5.q1
        public final q1.b f(int i10, q1.b bVar, boolean z10) {
            Integer num = z10 ? 0 : null;
            Object obj = z10 ? a.f23242e : null;
            h6.a aVar = h6.a.f23843c;
            bVar.f5214a = num;
            bVar.f5215b = obj;
            bVar.f5216c = 0;
            bVar.f5217d = -9223372036854775807L;
            bVar.f5218e = 0L;
            bVar.f5220g = aVar;
            bVar.f5219f = true;
            return bVar;
        }

        @Override // c5.q1
        public final int h() {
            return 1;
        }

        @Override // c5.q1
        public final Object l(int i10) {
            return a.f23242e;
        }

        @Override // c5.q1
        public final q1.c m(int i10, q1.c cVar, long j) {
            cVar.b(q1.c.f5221r, this.f23245b, null, -9223372036854775807L, -9223372036854775807L, -9223372036854775807L, false, true, null, 0L, -9223372036854775807L, 0, 0, 0L);
            cVar.f5233l = true;
            return cVar;
        }

        @Override // c5.q1
        public final int o() {
            return 1;
        }
    }

    public m(q qVar, boolean z10) {
        boolean z11;
        this.j = qVar;
        if (z10) {
            qVar.getClass();
            z11 = true;
        } else {
            z11 = false;
        }
        this.f23234k = z11;
        this.f23235l = new q1.c();
        this.f23236m = new q1.b();
        qVar.getClass();
        this.f23237n = new a(new b(qVar.c()), q1.c.f5221r, a.f23242e);
    }

    @Override // g6.q
    public final t0 c() {
        return this.j.c();
    }

    @Override // g6.q
    public final void k() {
    }

    @Override // g6.q
    public final void l(o oVar) {
        l lVar = (l) oVar;
        if (lVar.f23230e != null) {
            q qVar = lVar.f23229d;
            qVar.getClass();
            qVar.l(lVar.f23230e);
        }
        if (oVar == this.f23238o) {
            this.f23238o = null;
        }
    }

    @Override // g6.a
    public final void s(c7.c0 c0Var) {
        this.f23209i = c0Var;
        this.f23208h = j0.n(null);
        if (this.f23234k) {
            return;
        }
        this.f23239p = true;
        x(null, this.j);
    }

    @Override // g6.f, g6.a
    public final void u() {
        this.f23240q = false;
        this.f23239p = false;
        super.u();
    }

    @Override // g6.f
    public final q.a v(Void r10, q.a aVar) {
        Object obj = aVar.f23253a;
        Object obj2 = this.f23237n.f23244d;
        if (obj2 != null && obj2.equals(obj)) {
            obj = a.f23242e;
        }
        return aVar.b(obj);
    }

    /* JADX WARN: Code duplicated, block: B:19:0x0070  */
    /* JADX WARN: Code duplicated, block: B:35:0x00cc  */
    /* JADX WARN: Code duplicated, block: B:37:? A[RETURN, SYNTHETIC] */
    @Override // g6.f
    public final void w(Object obj, g6.a aVar, q1 q1Var) {
        long j;
        a aVar2;
        q.a aVarB;
        a aVar3;
        if (this.f23240q) {
            a aVar4 = this.f23237n;
            this.f23237n = new a(q1Var, aVar4.f23243c, aVar4.f23244d);
            l lVar = this.f23238o;
            if (lVar != null) {
                z(lVar.f23233h);
            }
        } else {
            if (!q1Var.p()) {
                q1.c cVar = this.f23235l;
                q1Var.n(0, cVar);
                long j10 = cVar.f5234m;
                Object obj2 = cVar.f5223a;
                l lVar2 = this.f23238o;
                if (lVar2 != null) {
                    long j11 = lVar2.f23227b;
                    a aVar5 = this.f23237n;
                    Object obj3 = lVar2.f23226a.f23253a;
                    q1.b bVar = this.f23236m;
                    aVar5.g(obj3, bVar);
                    long j12 = bVar.f5218e + j11;
                    this.f23237n.m(0, cVar, 0L);
                    if (j12 != cVar.f5234m) {
                        j = j12;
                    } else {
                        j = j10;
                    }
                } else {
                    j = j10;
                }
                Pair<Object, Long> pairI = q1Var.i(this.f23235l, this.f23236m, 0, j);
                Object obj4 = pairI.first;
                long jLongValue = ((Long) pairI.second).longValue();
                if (this.f23241r) {
                    a aVar6 = this.f23237n;
                    aVar2 = new a(q1Var, aVar6.f23243c, aVar6.f23244d);
                } else {
                    aVar2 = new a(q1Var, obj2, obj4);
                }
                this.f23237n = aVar2;
                l lVar3 = this.f23238o;
                if (lVar3 != null) {
                    z(jLongValue);
                    q.a aVar7 = lVar3.f23226a;
                    Object obj5 = aVar7.f23253a;
                    if (this.f23237n.f23244d != null && obj5.equals(a.f23242e)) {
                        obj5 = this.f23237n.f23244d;
                    }
                    aVarB = aVar7.b(obj5);
                }
                this.f23241r = true;
                this.f23240q = true;
                t(this.f23237n);
                if (aVarB != null) {
                    l lVar4 = this.f23238o;
                    lVar4.getClass();
                    lVar4.b(aVarB);
                }
            }
            if (this.f23241r) {
                a aVar8 = this.f23237n;
                aVar3 = new a(q1Var, aVar8.f23243c, aVar8.f23244d);
            } else {
                aVar3 = new a(q1Var, q1.c.f5221r, a.f23242e);
            }
            this.f23237n = aVar3;
        }
        aVarB = null;
        this.f23241r = true;
        this.f23240q = true;
        t(this.f23237n);
        if (aVarB != null) {
            l lVar5 = this.f23238o;
            lVar5.getClass();
            lVar5.b(aVarB);
        }
    }

    @Override // g6.q
    /* JADX INFO: renamed from: y, reason: merged with bridge method [inline-methods] */
    public final l n(q.a aVar, c7.m mVar, long j) {
        l lVar = new l(aVar, mVar, j);
        d7.a.d(lVar.f23229d == null);
        q qVar = this.j;
        lVar.f23229d = qVar;
        if (!this.f23240q) {
            this.f23238o = lVar;
            if (!this.f23239p) {
                this.f23239p = true;
                x(null, qVar);
            }
            return lVar;
        }
        Object obj = aVar.f23253a;
        if (this.f23237n.f23244d != null && obj.equals(a.f23242e)) {
            obj = this.f23237n.f23244d;
        }
        lVar.b(aVar.b(obj));
        return lVar;
    }

    @RequiresNonNull({"unpreparedMaskingMediaPeriod"})
    public final void z(long j) {
        l lVar = this.f23238o;
        int iB = this.f23237n.b(lVar.f23226a.f23253a);
        if (iB == -1) {
            return;
        }
        a aVar = this.f23237n;
        q1.b bVar = this.f23236m;
        aVar.f(iB, bVar, false);
        long j10 = bVar.f5217d;
        if (j10 != -9223372036854775807L && j >= j10) {
            j = Math.max(0L, j10 - 1);
        }
        lVar.f23233h = j;
    }
}
