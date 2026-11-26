package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.CountedCompleter;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class w5 extends b {
    public final a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final IntFunction f25355k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final long f25356l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final long f25357m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f25358n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public volatile boolean f25359o;

    public w5(a aVar, w3 w3Var, Spliterator spliterator, IntFunction intFunction, long j, long j10) {
        super(w3Var, spliterator);
        this.j = aVar;
        this.f25355k = intFunction;
        this.f25356l = j;
        this.f25357m = j10;
    }

    public w5(w5 w5Var, Spliterator spliterator) {
        super(w5Var, spliterator);
        this.j = w5Var.j;
        this.f25355k = w5Var.f25355k;
        this.f25356l = w5Var.f25356l;
        this.f25357m = w5Var.f25357m;
    }

    @Override // j$.util.stream.d
    public final Object a() {
        if (b()) {
            z6 z6Var = z6.SIZED;
            a aVar = this.j;
            int i10 = aVar.j;
            int i11 = z6Var.f25413e;
            z1 z1VarB0 = this.j.B0((i10 & i11) == i11 ? aVar.k0(this.f25078b) : -1L, this.f25355k);
            m5 m5VarQ0 = this.j.Q0(((a) this.f25077a).f25024m, z1VarB0);
            w3 w3Var = this.f25077a;
            w3Var.g0(this.f25078b, w3Var.G0(m5VarQ0));
            return z1VarB0.build();
        }
        z1 z1VarB1 = this.j.B0(-1L, this.f25355k);
        if (this.f25356l == 0) {
            m5 m5VarQ1 = this.j.Q0(((a) this.f25077a).f25024m, z1VarB1);
            w3 w3Var2 = this.f25077a;
            w3Var2.g0(this.f25078b, w3Var2.G0(m5VarQ1));
        } else {
            this.f25077a.F0(this.f25078b, z1VarB1);
        }
        h2 h2VarBuild = z1VarB1.build();
        this.f25358n = h2VarBuild.count();
        this.f25359o = true;
        this.f25078b = null;
        return h2VarBuild;
    }

    @Override // j$.util.stream.d
    public final d c(Spliterator spliterator) {
        return new w5(this, spliterator);
    }

    @Override // j$.util.stream.b
    public final void f() {
        this.f25041i = true;
        if (this.f25359o) {
            d(w3.i0(this.j.M0()));
        }
    }

    @Override // j$.util.stream.b
    public final Object h() {
        return w3.i0(this.j.M0());
    }

    public final long j(long j) {
        if (this.f25359o) {
            return this.f25358n;
        }
        w5 w5Var = (w5) this.f25080d;
        w5 w5Var2 = (w5) this.f25081e;
        if (w5Var == null || w5Var2 == null) {
            return this.f25358n;
        }
        long j10 = w5Var.j(j);
        return j10 >= j ? j10 : w5Var2.j(j) + j10;
    }

    @Override // j$.util.stream.d, java.util.concurrent.CountedCompleter
    public final void onCompletion(CountedCompleter countedCompleter) {
        w5 w5Var;
        h2 h2VarE0;
        d dVar = this.f25080d;
        if (dVar != null) {
            this.f25358n = ((w5) dVar).f25358n + ((w5) this.f25081e).f25358n;
            if (this.f25041i) {
                this.f25358n = 0L;
                h2VarE0 = w3.i0(this.j.M0());
            } else if (this.f25358n == 0) {
                h2VarE0 = w3.i0(this.j.M0());
            } else {
                h2VarE0 = ((w5) this.f25080d).f25358n == 0 ? (h2) ((w5) this.f25081e).i() : w3.e0(this.j.M0(), (h2) ((w5) this.f25080d).i(), (h2) ((w5) this.f25081e).i());
            }
            h2 h2VarI = h2VarE0;
            if (b()) {
                h2VarI = h2VarI.i(this.f25356l, this.f25357m >= 0 ? Math.min(h2VarI.count(), this.f25356l + this.f25357m) : this.f25358n, this.f25355k);
            }
            d(h2VarI);
            this.f25359o = true;
        }
        if (this.f25357m >= 0 && !b()) {
            long j = this.f25356l + this.f25357m;
            long j10 = this.f25359o ? this.f25358n : j(j);
            if (j10 >= j) {
                g();
            } else {
                w5 w5Var2 = (w5) ((d) getCompleter());
                Object obj = this;
                while (true) {
                    if (w5Var2 == null) {
                        if (j10 >= j) {
                            break;
                        }
                    } else {
                        if (obj == w5Var2.f25081e && (w5Var = (w5) w5Var2.f25080d) != null) {
                            long j11 = w5Var.j(j) + j10;
                            if (j11 >= j) {
                                break;
                            } else {
                                j10 = j11;
                            }
                        }
                        obj = w5Var2;
                        w5Var2 = (w5) ((d) w5Var2.getCompleter());
                    }
                }
                g();
            }
        }
        super.onCompletion(countedCompleter);
    }
}
