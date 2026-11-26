package d5;

import a0.g;
import a3.c;
import android.os.Looper;
import android.os.SystemClock;
import android.util.SparseArray;
import androidx.appcompat.app.s;
import androidx.appcompat.widget.a0;
import androidx.appcompat.widget.y;
import androidx.appcompat.widget.z;
import androidx.mediarouter.media.x;
import androidx.transition.j;
import c5.d1;
import c5.e;
import c5.f;
import c5.f1;
import c5.g1;
import c5.m;
import c5.q1;
import c5.t0;
import c5.u0;
import c7.d;
import com.applovin.impl.v8;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.huawei.hms.ads.br;
import d7.j0;
import d7.k;
import d7.o;
import e5.l;
import f5.h;
import g6.n;
import g6.p;
import g6.q;
import g6.u;
import java.io.IOException;
import java.util.List;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;
import q9.l0;
import q9.m0;
import q9.r;
import q9.t;

/* JADX INFO: loaded from: classes.dex */
public final class a implements g1.d, l, u, d.a, com.google.android.exoplayer2.drm.d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final q1.b f21427a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final q1.c f21428b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final C0212a f21429c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseArray<b.a> f21430d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o<b> f21431e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public e f21432f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public k f21433g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f21434h;

    /* JADX INFO: renamed from: d5.a$a, reason: collision with other inner class name */
    public static final class C0212a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final q1.b f21435a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public r<q.a> f21436b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public m0 f21437c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public q.a f21438d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public q.a f21439e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public q.a f21440f;

        public C0212a(q1.b bVar) {
            this.f21435a = bVar;
            r.b bVar2 = r.f31581b;
            this.f21436b = l0.f31543e;
            this.f21437c = m0.f31547g;
        }

        /* JADX WARN: Multi-variable type inference failed */
        public static q.a b(e eVar, r rVar, q.a aVar, q1.b bVar) {
            q1 q1VarT = eVar.t();
            int iF = eVar.F();
            Object objL = q1VarT.p() ? null : q1VarT.l(iF);
            int iB = (eVar.a() || q1VarT.p()) ? -1 : q1VarT.f(iF, bVar, false).b(f.b(eVar.getCurrentPosition()) - bVar.f5218e);
            for (int i10 = 0; i10 < rVar.size(); i10++) {
                q.a aVar2 = (q.a) rVar.get(i10);
                if (c(aVar2, objL, eVar.a(), eVar.o(), eVar.H(), iB)) {
                    return aVar2;
                }
            }
            if (rVar.isEmpty() && aVar != null && c(aVar, objL, eVar.a(), eVar.o(), eVar.H(), iB)) {
                return aVar;
            }
            return null;
        }

        public static boolean c(q.a aVar, Object obj, boolean z10, int i10, int i11, int i12) {
            Object obj2 = aVar.f23253a;
            int i13 = aVar.f23254b;
            if (!obj2.equals(obj)) {
                return false;
            }
            if (z10 && i13 == i10 && aVar.f23255c == i11) {
                return true;
            }
            return !z10 && i13 == -1 && aVar.f23257e == i12;
        }

        public final void a(t.a<q.a, q1> aVar, q.a aVar2, q1 q1Var) {
            if (aVar2 == null) {
                return;
            }
            if (q1Var.b(aVar2.f23253a) != -1) {
                aVar.a(aVar2, q1Var);
                return;
            }
            q1 q1Var2 = (q1) this.f21437c.get(aVar2);
            if (q1Var2 != null) {
                aVar.a(aVar2, q1Var2);
            }
        }

        public final void d(q1 q1Var) {
            t.a<q.a, q1> aVar = new t.a<>();
            aVar.f31591a = new Object[8];
            aVar.f31592b = 0;
            if (this.f21436b.isEmpty()) {
                a(aVar, this.f21439e, q1Var);
                if (!p9.e.a(this.f21440f, this.f21439e)) {
                    a(aVar, this.f21440f, q1Var);
                }
                if (!p9.e.a(this.f21438d, this.f21439e) && !p9.e.a(this.f21438d, this.f21440f)) {
                    a(aVar, this.f21438d, q1Var);
                }
            } else {
                for (int i10 = 0; i10 < this.f21436b.size(); i10++) {
                    a(aVar, this.f21436b.get(i10), q1Var);
                }
                if (!this.f21436b.contains(this.f21438d)) {
                    a(aVar, this.f21438d, q1Var);
                }
            }
            this.f21437c = m0.r(aVar.f31592b, aVar.f31591a);
        }
    }

    public a() {
        int i10 = j0.f21513a;
        Looper looperMyLooper = Looper.myLooper();
        this.f21431e = new o<>(looperMyLooper == null ? Looper.getMainLooper() : looperMyLooper, d7.b.f21465a, new a9.a(6));
        q1.b bVar = new q1.b();
        this.f21427a = bVar;
        this.f21428b = new q1.c();
        this.f21429c = new C0212a(bVar);
        this.f21430d = new SparseArray<>();
    }

    @Override // e7.j
    public final void A(int i10, int i11) {
        b.a aVarE0 = e0();
        f0(aVarE0, 1029, new j(aVarE0, i10, i11));
    }

    @Override // com.google.android.exoplayer2.drm.d
    public final void B(int i10, q.a aVar, int i11) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1030, new g(aVarD0, i11, 9));
    }

    @Override // c5.g1.b
    public final void C(TrackGroupArray trackGroupArray, b7.g gVar) {
        b.a aVarA0 = a0();
        f0(aVarA0, 2, new a0.a(aVarA0, trackGroupArray, gVar));
    }

    @Override // e5.l
    public final void D(long j, long j10, String str) {
        b.a aVarE0 = e0();
        f0(aVarE0, br.L, new com.applovin.impl.mediation.ads.d(aVarE0, str, j10, j));
    }

    @Override // c5.g1.b
    public final /* synthetic */ void E(int i10) {
    }

    @Override // g5.b
    public final /* synthetic */ void F(g5.a aVar) {
    }

    @Override // com.google.android.exoplayer2.drm.d
    public final void G(int i10, q.a aVar, Exception exc) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1032, new androidx.appcompat.widget.q(aVarD0, exc));
    }

    @Override // c5.g1.b
    public final void H(d1 d1Var) {
        p pVar;
        b.a aVarC0 = (!(d1Var instanceof m) || (pVar = ((m) d1Var).f5097h) == null) ? null : c0(new q.a(pVar));
        if (aVarC0 == null) {
            aVarC0 = a0();
        }
        f0(aVarC0, 11, new x(aVarC0, d1Var, 7));
    }

    @Override // e7.j
    public final void I(e7.q qVar) {
        b.a aVarE0 = e0();
        f0(aVarE0, 1028, new com.applovin.impl.sdk.ad.e(aVarE0, qVar));
    }

    @Override // c5.g1.b
    public final void J(boolean z10) {
        b.a aVarA0 = a0();
        f0(aVarA0, 4, new androidx.appcompat.widget.q(aVarA0, z10));
    }

    @Override // g6.u
    public final void K(int i10, q.a aVar, g6.k kVar, n nVar, IOException iOException, boolean z10) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1003, new z(aVarD0, kVar, nVar, iOException, z10));
    }

    @Override // c5.g1.b
    public final void L(int i10, boolean z10) {
        b.a aVarA0 = a0();
        f0(aVarA0, 6, new s(aVarA0, z10, i10));
    }

    @Override // e5.f
    public final void M(float f10) {
        b.a aVarE0 = e0();
        f0(aVarE0, 1019, new androidx.appcompat.widget.x(aVarE0, f10));
    }

    @Override // e5.l
    public final void N(Format format, h hVar) {
        b.a aVarE0 = e0();
        f0(aVarE0, br.f12679a, new c(aVarE0, format, hVar));
    }

    @Override // com.google.android.exoplayer2.drm.d
    public final void O(int i10, q.a aVar) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1033, new c(aVarD0));
    }

    @Override // c5.g1.b
    public final void P(int i10, g1.e eVar, g1.e eVar2) {
        if (i10 == 1) {
            this.f21434h = false;
        }
        e eVar3 = this.f21432f;
        eVar3.getClass();
        C0212a c0212a = this.f21429c;
        c0212a.f21438d = C0212a.b(eVar3, c0212a.f21436b, c0212a.f21439e, c0212a.f21435a);
        b.a aVarA0 = a0();
        f0(aVarA0, 12, new a0(aVarA0, i10, eVar, eVar2));
    }

    @Override // g6.u
    public final void Q(int i10, q.a aVar, n nVar) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1005, new androidx.appcompat.app.r(aVarD0, nVar));
    }

    @Override // c5.g1.b
    public final void R(t0 t0Var, int i10) {
        b.a aVarA0 = a0();
        f0(aVarA0, 1, new com.applovin.impl.mediation.ads.d(aVarA0, t0Var, i10));
    }

    @Override // c5.g1.b
    public final void S(int i10, boolean z10) {
        b.a aVarA0 = a0();
        f0(aVarA0, -1, new y(aVarA0, z10, i10));
    }

    @Override // e5.l
    public final void T(f5.e eVar) {
        b.a aVarC0 = c0(this.f21429c.f21439e);
        f0(aVarC0, 1014, new s(aVarC0, eVar));
    }

    @Override // e5.l
    public final void U(Exception exc) {
        b.a aVarE0 = e0();
        f0(aVarE0, 1037, new androidx.appcompat.view.menu.r(aVarE0, exc));
    }

    @Override // c5.g1.b
    public final /* synthetic */ void V(d1 d1Var) {
    }

    @Override // e5.l
    public final void W(int i10, long j, long j10) {
        b.a aVarE0 = e0();
        f0(aVarE0, 1012, new com.applovin.impl.mediation.ads.d(aVarE0, i10, j, j10));
    }

    @Override // g6.u
    public final void X(int i10, q.a aVar, g6.k kVar, n nVar) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1002, new v8(aVarD0, kVar, nVar));
    }

    @Override // g6.u
    public final void Y(int i10, q.a aVar, n nVar) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1004, new androidx.appcompat.app.q(aVarD0, nVar));
    }

    @Override // c5.g1.b
    public final void Z(boolean z10) {
        b.a aVarA0 = a0();
        f0(aVarA0, 8, new androidx.appcompat.app.q(aVarA0, z10));
    }

    @Override // e5.f
    public final void a(boolean z10) {
        b.a aVarE0 = e0();
        f0(aVarE0, 1017, new a9.b(aVarE0, z10));
    }

    public final b.a a0() {
        return c0(this.f21429c.f21438d);
    }

    @Override // e7.j
    public final /* synthetic */ void b(int i10, float f10, int i11, int i12) {
    }

    @RequiresNonNull({"player"})
    public final b.a b0(q1 q1Var, int i10, q.a aVar) {
        q.a aVar2 = q1Var.p() ? null : aVar;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        boolean z10 = q1Var.equals(this.f21432f.t()) && i10 == this.f21432f.h();
        long jC = 0;
        if (aVar2 == null || !aVar2.a()) {
            if (z10) {
                jC = this.f21432f.J();
            } else if (!q1Var.p()) {
                jC = f.c(q1Var.m(i10, this.f21428b, 0L).f5234m);
            }
        } else if (z10 && this.f21432f.o() == aVar2.f23254b && this.f21432f.H() == aVar2.f23255c) {
            jC = this.f21432f.getCurrentPosition();
        }
        return new b.a(jElapsedRealtime, q1Var, i10, aVar2, jC, this.f21432f.t(), this.f21432f.h(), this.f21429c.f21438d, this.f21432f.getCurrentPosition(), this.f21432f.b());
    }

    @Override // e7.j
    public final /* synthetic */ void c() {
    }

    public final b.a c0(q.a aVar) {
        this.f21432f.getClass();
        q1 q1Var = aVar == null ? null : (q1) this.f21429c.f21437c.get(aVar);
        if (aVar != null && q1Var != null) {
            return b0(q1Var, q1Var.g(aVar.f23253a, this.f21427a).f5216c, aVar);
        }
        int iH = this.f21432f.h();
        q1 q1VarT = this.f21432f.t();
        if (iH >= q1VarT.o()) {
            q1VarT = q1.f5213a;
        }
        return b0(q1VarT, iH, null);
    }

    @Override // e5.l
    public final void d(Exception exc) {
        b.a aVarE0 = e0();
        f0(aVarE0, 1018, new a0.f(aVarE0, exc));
    }

    public final b.a d0(int i10, q.a aVar) {
        this.f21432f.getClass();
        if (aVar != null) {
            return ((q1) this.f21429c.f21437c.get(aVar)) != null ? c0(aVar) : b0(q1.f5213a, i10, aVar);
        }
        q1 q1VarT = this.f21432f.t();
        if (i10 >= q1VarT.o()) {
            q1VarT = q1.f5213a;
        }
        return b0(q1VarT, i10, null);
    }

    @Override // r6.j
    public final /* synthetic */ void e(List list) {
    }

    public final b.a e0() {
        return c0(this.f21429c.f21440f);
    }

    @Override // c5.g1.b
    public final void f() {
        b.a aVarA0 = a0();
        f0(aVarA0, -1, new androidx.appcompat.app.r(aVarA0));
    }

    public final void f0(b.a aVar, int i10, o.a<b> aVar2) {
        this.f21430d.put(i10, aVar);
        o<b> oVar = this.f21431e;
        oVar.b(i10, aVar2);
        oVar.a();
    }

    @Override // c5.g1.b
    public final void g(int i10) {
        b.a aVarA0 = a0();
        f0(aVarA0, 7, new androidx.appcompat.view.menu.r(aVarA0, i10));
    }

    @Override // c5.g1.b
    public final /* synthetic */ void h(boolean z10) {
    }

    @Override // c5.g1.b
    public final /* synthetic */ void i(g1 g1Var, g1.c cVar) {
    }

    @Override // c5.g1.b
    @Deprecated
    public final void j(List<Metadata> list) {
        b.a aVarA0 = a0();
        f0(aVarA0, 3, new c5.t(aVarA0, list));
    }

    @Override // c5.g1.b
    public final void k(u0 u0Var) {
        b.a aVarA0 = a0();
        f0(aVarA0, 15, new androidx.appcompat.widget.p(aVarA0, u0Var));
    }

    @Override // com.google.android.exoplayer2.drm.d
    public final void l(int i10, q.a aVar) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1035, new androidx.appcompat.widget.p(aVarD0));
    }

    @Override // c5.g1.b
    public final void m(f1 f1Var) {
        b.a aVarA0 = a0();
        f0(aVarA0, 13, new c(aVarA0, f1Var));
    }

    @Override // c5.g1.b
    public final void n(int i10) {
        b.a aVarA0 = a0();
        f0(aVarA0, 5, new z(aVarA0, i10));
    }

    @Override // e5.l
    public final void o(String str) {
        b.a aVarE0 = e0();
        f0(aVarE0, 1013, new a9.a(aVarE0, str, 4));
    }

    @Override // c5.g1.b
    public final void p(boolean z10) {
        b.a aVarA0 = a0();
        f0(aVarA0, 10, new a0(aVarA0, z10));
    }

    @Override // g6.u
    public final void q(int i10, q.a aVar, g6.k kVar, n nVar) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1000, new s(aVarD0, kVar, nVar));
    }

    @Override // y5.c
    public final void r(Metadata metadata) {
        b.a aVarA0 = a0();
        f0(aVarA0, br.F, new a9.a(aVarA0, metadata, 5));
    }

    @Override // com.google.android.exoplayer2.drm.d
    public final void s(int i10, q.a aVar) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1031, new androidx.appcompat.app.t(aVarD0));
    }

    @Override // c5.g1.b
    public final void t(int i10) {
        b.a aVarA0 = a0();
        f0(aVarA0, 9, new a9.b(aVarA0, i10));
    }

    @Override // g5.b
    public final /* synthetic */ void u(int i10, boolean z10) {
    }

    @Override // g6.u
    public final void v(int i10, q.a aVar, g6.k kVar, n nVar) {
        b.a aVarD0 = d0(i10, aVar);
        f0(aVarD0, 1001, new y(aVarD0, kVar, nVar));
    }

    @Override // c5.g1.b
    public final void w(g1.a aVar) {
        b.a aVarA0 = a0();
        f0(aVarA0, 14, new androidx.appcompat.app.t(aVarA0, aVar));
    }

    @Override // c5.g1.b
    public final void x(q1 q1Var, int i10) {
        e eVar = this.f21432f;
        eVar.getClass();
        C0212a c0212a = this.f21429c;
        c0212a.f21438d = C0212a.b(eVar, c0212a.f21436b, c0212a.f21439e, c0212a.f21435a);
        c0212a.d(eVar.t());
        b.a aVarA0 = a0();
        f0(aVarA0, 0, new g(aVarA0, i10, 8));
    }

    @Override // e5.l
    public final void y(long j) {
        b.a aVarE0 = e0();
        f0(aVarE0, br.f12680b, new androidx.appcompat.app.q(aVarE0, j));
    }

    @Override // e5.l
    public final void z(f5.e eVar) {
        b.a aVarE0 = e0();
        f0(aVarE0, br.D, new x(aVarE0, eVar, 6));
    }
}
