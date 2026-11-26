package l5;

import d7.j0;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public abstract class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final C0270a f27293a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f f27294b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public c f27295c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f27296d;

    /* JADX INFO: renamed from: l5.a$a, reason: collision with other inner class name */
    public static class C0270a implements u {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final d f27297a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f27298b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f27299c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f27300d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f27301e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final long f27302f;

        public C0270a(d dVar, long j, long j10, long j11, long j12, long j13) {
            this.f27297a = dVar;
            this.f27298b = j;
            this.f27299c = j10;
            this.f27300d = j11;
            this.f27301e = j12;
            this.f27302f = j13;
        }

        @Override // l5.u
        public final boolean c() {
            return true;
        }

        @Override // l5.u
        public final long d() {
            return this.f27298b;
        }

        @Override // l5.u
        public final u.a g(long j) {
            v vVar = new v(j, c.a(this.f27297a.a(j), 0L, this.f27299c, this.f27300d, this.f27301e, this.f27302f));
            return new u.a(vVar, vVar);
        }
    }

    public static final class b implements d {
        @Override // l5.a.d
        public final long a(long j) {
            return j;
        }
    }

    public static class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f27303a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f27304b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f27305c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f27306d = 0;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f27307e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f27308f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public long f27309g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public long f27310h;

        public c(long j, long j10, long j11, long j12, long j13, long j14) {
            this.f27303a = j;
            this.f27304b = j10;
            this.f27307e = j11;
            this.f27308f = j12;
            this.f27309g = j13;
            this.f27305c = j14;
            this.f27310h = a(j10, 0L, j11, j12, j13, j14);
        }

        public static long a(long j, long j10, long j11, long j12, long j13, long j14) {
            if (j12 + 1 >= j13 || j10 + 1 >= j11) {
                return j12;
            }
            long j15 = (long) ((j - j10) * ((j13 - j12) / (j11 - j10)));
            return j0.l(((j15 + j12) - j14) - (j15 / 20), j12, j13 - 1);
        }
    }

    public interface d {
        long a(long j);
    }

    public static final class e {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public static final e f27311d = new e(-3, -9223372036854775807L, -1);

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f27312a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f27313b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f27314c;

        public e(int i10, long j, long j10) {
            this.f27312a = i10;
            this.f27313b = j;
            this.f27314c = j10;
        }
    }

    public interface f {
        e a(i iVar, long j) throws IOException;

        void b();
    }

    public a(d dVar, f fVar, long j, long j10, long j11, long j12, long j13, int i10) {
        this.f27294b = fVar;
        this.f27296d = i10;
        this.f27293a = new C0270a(dVar, j, j10, j11, j12, j13);
    }

    public static int b(i iVar, long j, t tVar) {
        if (j == iVar.getPosition()) {
            return 0;
        }
        tVar.f27363a = j;
        return 1;
    }

    public final int a(i iVar, t tVar) throws IOException {
        while (true) {
            c cVar = this.f27295c;
            d7.a.e(cVar);
            long j = cVar.f27308f;
            long j10 = cVar.f27309g;
            long j11 = cVar.f27310h;
            long j12 = j10 - j;
            long j13 = this.f27296d;
            f fVar = this.f27294b;
            if (j12 <= j13) {
                this.f27295c = null;
                fVar.b();
                return b(iVar, j, tVar);
            }
            long position = j11 - iVar.getPosition();
            if (position < 0 || position > 262144) {
                return b(iVar, j11, tVar);
            }
            iVar.n((int) position);
            iVar.d();
            e eVarA = fVar.a(iVar, cVar.f27304b);
            int i10 = eVarA.f27312a;
            long j14 = eVarA.f27313b;
            long j15 = eVarA.f27314c;
            if (i10 == -3) {
                this.f27295c = null;
                fVar.b();
                return b(iVar, j11, tVar);
            }
            if (i10 == -2) {
                cVar.f27306d = j14;
                cVar.f27308f = j15;
                cVar.f27310h = c.a(cVar.f27304b, j14, cVar.f27307e, j15, cVar.f27309g, cVar.f27305c);
            } else {
                if (i10 != -1) {
                    if (i10 != 0) {
                        throw new IllegalStateException("Invalid case");
                    }
                    long position2 = j15 - iVar.getPosition();
                    if (position2 >= 0 && position2 <= 262144) {
                        iVar.n((int) position2);
                    }
                    this.f27295c = null;
                    fVar.b();
                    return b(iVar, j15, tVar);
                }
                cVar.f27307e = j14;
                cVar.f27309g = j15;
                cVar.f27310h = c.a(cVar.f27304b, cVar.f27306d, j14, cVar.f27308f, j15, cVar.f27305c);
            }
        }
    }

    public final void c(long j) {
        c cVar = this.f27295c;
        if (cVar == null || cVar.f27303a != j) {
            C0270a c0270a = this.f27293a;
            this.f27295c = new c(j, c0270a.f27297a.a(j), c0270a.f27299c, c0270a.f27300d, c0270a.f27301e, c0270a.f27302f);
        }
    }
}
