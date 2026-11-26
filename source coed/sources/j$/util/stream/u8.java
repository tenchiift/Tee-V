package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.CountedCompleter;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class u8 extends b {
    public final a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final IntFunction f25326k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final boolean f25327l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f25328m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f25329n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public volatile boolean f25330o;

    public u8(a aVar, w3 w3Var, Spliterator spliterator, IntFunction intFunction) {
        super(w3Var, spliterator);
        this.j = aVar;
        this.f25326k = intFunction;
        this.f25327l = z6.ORDERED.l(((a) w3Var).f25024m);
    }

    public u8(u8 u8Var, Spliterator spliterator) {
        super(u8Var, spliterator);
        this.j = u8Var.j;
        this.f25326k = u8Var.f25326k;
        this.f25327l = u8Var.f25327l;
    }

    @Override // j$.util.stream.d
    public final Object a() {
        z1 z1VarB0 = this.f25077a.B0(-1L, this.f25326k);
        m5 m5VarQ0 = this.j.Q0(((a) this.f25077a).f25024m, z1VarB0);
        w3 w3Var = this.f25077a;
        boolean zG0 = w3Var.g0(this.f25078b, w3Var.G0(m5VarQ0));
        this.f25329n = zG0;
        if (zG0) {
            g();
        }
        h2 h2VarBuild = z1VarB0.build();
        this.f25328m = h2VarBuild.count();
        return h2VarBuild;
    }

    @Override // j$.util.stream.d
    public final d c(Spliterator spliterator) {
        return new u8(this, spliterator);
    }

    @Override // j$.util.stream.b
    public final void f() {
        this.f25041i = true;
        if (this.f25327l && this.f25330o) {
            d(w3.i0(this.j.M0()));
        }
    }

    @Override // j$.util.stream.b
    public final Object h() {
        return w3.i0(this.j.M0());
    }

    /* JADX WARN: Code duplicated, block: B:15:0x0041  */
    /* JADX WARN: Code duplicated, block: B:17:0x0056  */
    /* JADX WARN: Code duplicated, block: B:18:0x005d  */
    /* JADX WARN: Code duplicated, block: B:20:0x0063  */
    /* JADX WARN: Code duplicated, block: B:21:0x006a  */
    @Override // j$.util.stream.d, java.util.concurrent.CountedCompleter
    public final void onCompletion(CountedCompleter countedCompleter) {
        u8 u8Var;
        u8 u8Var2;
        Object objE0;
        d dVar = this.f25080d;
        if (dVar != null) {
            this.f25329n = ((u8) dVar).f25329n | ((u8) this.f25081e).f25329n;
            if (this.f25327l && this.f25041i) {
                this.f25328m = 0L;
                objE0 = w3.i0(this.j.M0());
            } else if (this.f25327l) {
                u8 u8Var3 = (u8) this.f25080d;
                if (u8Var3.f25329n) {
                    this.f25328m = u8Var3.f25328m;
                    objE0 = (h2) u8Var3.i();
                } else {
                    u8Var = (u8) this.f25080d;
                    long j = u8Var.f25328m;
                    u8Var2 = (u8) this.f25081e;
                    this.f25328m = j + u8Var2.f25328m;
                    if (u8Var.f25328m == 0) {
                        objE0 = (h2) u8Var2.i();
                    } else if (u8Var2.f25328m == 0) {
                        objE0 = (h2) u8Var.i();
                    } else {
                        objE0 = w3.e0(this.j.M0(), (h2) ((u8) this.f25080d).i(), (h2) ((u8) this.f25081e).i());
                    }
                }
            } else {
                u8Var = (u8) this.f25080d;
                long j10 = u8Var.f25328m;
                u8Var2 = (u8) this.f25081e;
                this.f25328m = j10 + u8Var2.f25328m;
                if (u8Var.f25328m == 0) {
                    objE0 = (h2) u8Var2.i();
                } else if (u8Var2.f25328m == 0) {
                    objE0 = (h2) u8Var.i();
                } else {
                    objE0 = w3.e0(this.j.M0(), (h2) ((u8) this.f25080d).i(), (h2) ((u8) this.f25081e).i());
                }
            }
            d(objE0);
        }
        this.f25330o = true;
        super.onCompletion(countedCompleter);
    }
}
