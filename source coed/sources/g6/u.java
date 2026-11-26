package g6;

import android.os.Handler;
import com.google.android.exoplayer2.Format;
import d7.j0;
import java.io.IOException;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
public interface u {

    public static class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f23272a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final q.a f23273b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final CopyOnWriteArrayList<C0232a> f23274c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f23275d;

        /* JADX INFO: renamed from: g6.u$a$a, reason: collision with other inner class name */
        public static final class C0232a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public Handler f23276a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public u f23277b;
        }

        public a() {
            this(new CopyOnWriteArrayList(), 0, null, 0L);
        }

        public a(CopyOnWriteArrayList<C0232a> copyOnWriteArrayList, int i10, q.a aVar, long j) {
            this.f23274c = copyOnWriteArrayList;
            this.f23272a = i10;
            this.f23273b = aVar;
            this.f23275d = j;
        }

        public final long a(long j) {
            long jC = c5.f.c(j);
            if (jC == -9223372036854775807L) {
                return -9223372036854775807L;
            }
            return this.f23275d + jC;
        }

        public final void b(int i10, Format format, int i11, Object obj, long j) {
            c(new n(1, i10, format, i11, obj, a(j), -9223372036854775807L));
        }

        public final void c(n nVar) {
            for (C0232a c0232a : this.f23274c) {
                j0.I(c0232a.f23276a, new com.applovin.impl.mediation.ads.j(this, c0232a.f23277b, nVar, 5));
            }
        }

        public final void d(k kVar, int i10, int i11, Format format, int i12, Object obj, long j, long j10) {
            e(kVar, new n(i10, i11, format, i12, obj, a(j), a(j10)));
        }

        public final void e(k kVar, n nVar) {
            for (C0232a c0232a : this.f23274c) {
                j0.I(c0232a.f23276a, new com.applovin.impl.sdk.utils.a(this, c0232a.f23277b, kVar, nVar, 1));
            }
        }

        public final void f(k kVar, int i10) {
            g(kVar, i10, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L);
        }

        public final void g(k kVar, int i10, int i11, Format format, int i12, Object obj, long j, long j10) {
            h(kVar, new n(i10, i11, format, i12, obj, a(j), a(j10)));
        }

        public final void h(k kVar, n nVar) {
            for (C0232a c0232a : this.f23274c) {
                j0.I(c0232a.f23276a, new com.applovin.impl.mediation.ads.g(this, c0232a.f23277b, kVar, nVar, 2));
            }
        }

        public final void i(k kVar, int i10, int i11, Format format, int i12, Object obj, long j, long j10, IOException iOException, boolean z10) {
            k(kVar, new n(i10, i11, format, i12, obj, a(j), a(j10)), iOException, z10);
        }

        public final void j(k kVar, int i10, IOException iOException, boolean z10) {
            i(kVar, i10, -1, null, 0, null, -9223372036854775807L, -9223372036854775807L, iOException, z10);
        }

        public final void k(final k kVar, final n nVar, final IOException iOException, final boolean z10) {
            for (C0232a c0232a : this.f23274c) {
                final u uVar = c0232a.f23277b;
                j0.I(c0232a.f23276a, new Runnable() { // from class: g6.r
                    @Override // java.lang.Runnable
                    public final void run() {
                        u.a aVar = this.f23258a;
                        uVar.K(aVar.f23272a, aVar.f23273b, kVar, nVar, iOException, z10);
                    }
                });
            }
        }

        public final void l(k kVar, int i10, int i11, Format format, int i12, Object obj, long j, long j10) {
            m(kVar, new n(i10, i11, format, i12, obj, a(j), a(j10)));
        }

        public final void m(final k kVar, final n nVar) {
            for (C0232a c0232a : this.f23274c) {
                final u uVar = c0232a.f23277b;
                j0.I(c0232a.f23276a, new Runnable() { // from class: g6.s
                    @Override // java.lang.Runnable
                    public final void run() {
                        u.a aVar = this.f23264a;
                        uVar.q(aVar.f23272a, aVar.f23273b, kVar, nVar);
                    }
                });
            }
        }

        public final void n(final n nVar) {
            final q.a aVar = this.f23273b;
            aVar.getClass();
            for (C0232a c0232a : this.f23274c) {
                final u uVar = c0232a.f23277b;
                j0.I(c0232a.f23276a, new Runnable() { // from class: g6.t
                    @Override // java.lang.Runnable
                    public final void run() {
                        n nVar2 = nVar;
                        uVar.Q(this.f23268a.f23272a, aVar, nVar2);
                    }
                });
            }
        }
    }

    void K(int i10, q.a aVar, k kVar, n nVar, IOException iOException, boolean z10);

    void Q(int i10, q.a aVar, n nVar);

    void X(int i10, q.a aVar, k kVar, n nVar);

    void Y(int i10, q.a aVar, n nVar);

    void q(int i10, q.a aVar, k kVar, n nVar);

    void v(int i10, q.a aVar, k kVar, n nVar);
}
