package g4;

import b5.r;
import e4.o;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public abstract class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final g f23143a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f23144b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f23145c;

    public static abstract class a extends i {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final int f23146d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f23147e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final List<d> f23148f;

        public a(g gVar, long j, long j10, int i10, long j11, List<d> list) {
            super(gVar, j, j10);
            this.f23146d = i10;
            this.f23147e = j11;
            this.f23148f = list;
        }

        public abstract int b(long j);

        public final long c(int i10) {
            int i11 = this.f23146d;
            List<d> list = this.f23148f;
            return r.m(list != null ? list.get(i10 - i11).f23152a - this.f23145c : ((long) (i10 - i11)) * this.f23147e, 1000000L, this.f23144b);
        }

        public abstract g d(h.a aVar, int i10);

        public boolean e() {
            return this.f23148f != null;
        }
    }

    public static class b extends a {

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final List<g> f23149g;

        public b(g gVar, long j, long j10, int i10, long j11, List<d> list, List<g> list2) {
            super(gVar, j, j10, i10, j11, list);
            this.f23149g = list2;
        }

        @Override // g4.i.a
        public final int b(long j) {
            return (this.f23149g.size() + this.f23146d) - 1;
        }

        @Override // g4.i.a
        public final g d(h.a aVar, int i10) {
            return this.f23149g.get(i10 - this.f23146d);
        }

        @Override // g4.i.a
        public final boolean e() {
            return true;
        }
    }

    public static class c extends a {

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final j f23150g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final j f23151h;

        public c(g gVar, long j, long j10, int i10, long j11, List<d> list, j jVar, j jVar2) {
            super(gVar, j, j10, i10, j11, list);
            this.f23150g = jVar;
            this.f23151h = jVar2;
        }

        @Override // g4.i
        public final g a(h hVar) {
            j jVar = this.f23150g;
            if (jVar == null) {
                return this.f23143a;
            }
            o oVar = hVar.f23135a;
            return new g(jVar.a(0, oVar.f22104c, 0L, oVar.f22102a), 0L, -1L);
        }

        @Override // g4.i.a
        public final int b(long j) {
            int i10 = this.f23146d;
            List<d> list = this.f23148f;
            if (list != null) {
                return (list.size() + i10) - 1;
            }
            if (j == -1) {
                return -1;
            }
            long j10 = (this.f23147e * 1000000) / this.f23144b;
            int i11 = r.f4539a;
            return (i10 + ((int) (((j + j10) - 1) / j10))) - 1;
        }

        @Override // g4.i.a
        public final g d(h.a aVar, int i10) {
            int i11 = this.f23146d;
            List<d> list = this.f23148f;
            long j = list != null ? list.get(i10 - i11).f23152a : ((long) (i10 - i11)) * this.f23147e;
            o oVar = aVar.f23135a;
            return new g(this.f23151h.a(i10, oVar.f22104c, j, oVar.f22102a), 0L, -1L);
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public long f23152a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public long f23153b;
    }

    public static class e extends i {

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f23154d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f23155e;

        public e() {
            this(null, 1L, 0L, 0L, -1L);
        }

        public e(g gVar, long j, long j10, long j11, long j12) {
            super(gVar, j, j10);
            this.f23154d = j11;
            this.f23155e = j12;
        }
    }

    public i(g gVar, long j, long j10) {
        this.f23143a = gVar;
        this.f23144b = j;
        this.f23145c = j10;
    }

    public g a(h hVar) {
        return this.f23143a;
    }
}
