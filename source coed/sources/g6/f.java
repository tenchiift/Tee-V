package g6;

import android.os.Handler;
import c5.q1;
import d7.j0;
import java.io.IOException;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
public abstract class f<T> extends g6.a {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final HashMap<T, b<T>> f23207g = new HashMap<>();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public Handler f23208h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public c7.c0 f23209i;

    public final class a implements u, com.google.android.exoplayer2.drm.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final T f23210a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public u.a f23211b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public com.google.android.exoplayer2.drm.d.a f23212c;

        public a(T t10) {
            this.f23211b = f.this.o(null);
            this.f23212c = new com.google.android.exoplayer2.drm.d.a(f.this.f23171d.f9530c, 0, null);
            this.f23210a = t10;
        }

        @Override // com.google.android.exoplayer2.drm.d
        public final void B(int i10, q.a aVar, int i11) {
            if (a(i10, aVar)) {
                this.f23212c.c(i11);
            }
        }

        @Override // com.google.android.exoplayer2.drm.d
        public final void G(int i10, q.a aVar, Exception exc) {
            if (a(i10, aVar)) {
                this.f23212c.d(exc);
            }
        }

        @Override // g6.u
        public final void K(int i10, q.a aVar, k kVar, n nVar, IOException iOException, boolean z10) {
            if (a(i10, aVar)) {
                this.f23211b.k(kVar, b(nVar), iOException, z10);
            }
        }

        @Override // com.google.android.exoplayer2.drm.d
        public final void O(int i10, q.a aVar) {
            if (a(i10, aVar)) {
                this.f23212c.b();
            }
        }

        @Override // g6.u
        public final void Q(int i10, q.a aVar, n nVar) {
            if (a(i10, aVar)) {
                this.f23211b.n(b(nVar));
            }
        }

        @Override // g6.u
        public final void X(int i10, q.a aVar, k kVar, n nVar) {
            if (a(i10, aVar)) {
                this.f23211b.e(kVar, b(nVar));
            }
        }

        @Override // g6.u
        public final void Y(int i10, q.a aVar, n nVar) {
            if (a(i10, aVar)) {
                this.f23211b.c(b(nVar));
            }
        }

        public final boolean a(int i10, q.a aVar) {
            q.a aVarV;
            int i11;
            f fVar = f.this;
            if (aVar != null) {
                aVarV = fVar.v(this.f23210a, aVar);
                if (aVarV == null) {
                    return false;
                }
            } else {
                aVarV = null;
            }
            q.a aVar2 = aVarV;
            u.a aVar3 = this.f23211b;
            if (aVar3.f23272a == i10 && j0.a(aVar3.f23273b, aVar2)) {
                i11 = i10;
            } else {
                i11 = i10;
                this.f23211b = new u.a(fVar.f23170c.f23274c, i11, aVar2, 0L);
            }
            com.google.android.exoplayer2.drm.d.a aVar4 = this.f23212c;
            if (aVar4.f9528a == i11 && j0.a(aVar4.f9529b, aVar2)) {
                return true;
            }
            this.f23212c = new com.google.android.exoplayer2.drm.d.a(fVar.f23171d.f9530c, i11, aVar2);
            return true;
        }

        public final n b(n nVar) {
            long j = nVar.f23251f;
            long j10 = nVar.f23252g;
            return (j == j && j10 == j10) ? nVar : new n(nVar.f23246a, nVar.f23247b, nVar.f23248c, nVar.f23249d, nVar.f23250e, j, j10);
        }

        @Override // com.google.android.exoplayer2.drm.d
        public final void l(int i10, q.a aVar) {
            if (a(i10, aVar)) {
                this.f23212c.e();
            }
        }

        @Override // g6.u
        public final void q(int i10, q.a aVar, k kVar, n nVar) {
            if (a(i10, aVar)) {
                this.f23211b.m(kVar, b(nVar));
            }
        }

        @Override // com.google.android.exoplayer2.drm.d
        public final void s(int i10, q.a aVar) {
            if (a(i10, aVar)) {
                this.f23212c.a();
            }
        }

        @Override // g6.u
        public final void v(int i10, q.a aVar, k kVar, n nVar) {
            if (a(i10, aVar)) {
                this.f23211b.h(kVar, b(nVar));
            }
        }
    }

    public static final class b<T> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final q f23214a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final e f23215b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final f<T>.a f23216c;

        public b(q qVar, e eVar, a aVar) {
            this.f23214a = qVar;
            this.f23215b = eVar;
            this.f23216c = aVar;
        }
    }

    @Override // g6.a
    public final void q() {
        for (b<T> bVar : this.f23207g.values()) {
            bVar.f23214a.g(bVar.f23215b);
        }
    }

    @Override // g6.a
    public final void r() {
        for (b<T> bVar : this.f23207g.values()) {
            bVar.f23214a.h(bVar.f23215b);
        }
    }

    @Override // g6.a
    public void u() {
        HashMap<T, b<T>> map = this.f23207g;
        for (b<T> bVar : map.values()) {
            q qVar = bVar.f23214a;
            f<T>.a aVar = bVar.f23216c;
            qVar.f(bVar.f23215b);
            qVar.b(aVar);
            qVar.j(aVar);
        }
        map.clear();
    }

    public abstract q.a v(T t10, q.a aVar);

    public abstract void w(Object obj, g6.a aVar, q1 q1Var);

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r1v2, types: [g6.e, g6.q$b] */
    public final void x(final T t10, q qVar) {
        HashMap<T, b<T>> map = this.f23207g;
        d7.a.b(!map.containsKey(t10));
        ?? r10 = new q.b() { // from class: g6.e
            @Override // g6.q.b
            public final void a(a aVar, q1 q1Var) {
                this.f23202a.w(t10, aVar, q1Var);
            }
        };
        a aVar = new a(t10);
        map.put(t10, new b<>(qVar, r10, aVar));
        Handler handler = this.f23208h;
        handler.getClass();
        qVar.a(handler, aVar);
        Handler handler2 = this.f23208h;
        handler2.getClass();
        qVar.i(handler2, aVar);
        qVar.e(r10, this.f23209i);
        if (this.f23169b.isEmpty()) {
            qVar.g(r10);
        }
    }
}
