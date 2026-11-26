package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.CountedCompleter;
import java.util.function.IntFunction;

/* JADX INFO: loaded from: classes2.dex */
public final class t8 extends d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f25303h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final IntFunction f25304i;
    public final boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public long f25305k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f25306l;

    public t8(a aVar, w3 w3Var, Spliterator spliterator, IntFunction intFunction) {
        super(w3Var, spliterator);
        this.f25303h = aVar;
        this.f25304i = intFunction;
        this.j = z6.ORDERED.l(((a) w3Var).f25024m);
    }

    public t8(t8 t8Var, Spliterator spliterator) {
        super(t8Var, spliterator);
        this.f25303h = t8Var.f25303h;
        this.f25304i = t8Var.f25304i;
        this.j = t8Var.j;
    }

    /* JADX WARN: Code duplicated, block: B:9:0x001c  */
    @Override // j$.util.stream.d
    public final Object a() {
        long jK0;
        boolean zB = b();
        if (zB || !this.j) {
            jK0 = -1;
        } else {
            z6 z6Var = z6.SIZED;
            a aVar = this.f25303h;
            int i10 = aVar.j;
            int i11 = z6Var.f25413e;
            if ((i10 & i11) == i11) {
                jK0 = aVar.k0(this.f25078b);
            } else {
                jK0 = -1;
            }
        }
        z1 z1VarB0 = this.f25077a.B0(jK0, this.f25304i);
        s8 s8VarH = ((r8) this.f25303h).h(z1VarB0, this.j && !zB);
        this.f25077a.F0(this.f25078b, s8VarH);
        h2 h2VarBuild = z1VarB0.build();
        this.f25305k = h2VarBuild.count();
        this.f25306l = s8VarH.h();
        return h2VarBuild;
    }

    @Override // j$.util.stream.d
    public final d c(Spliterator spliterator) {
        return new t8(this, spliterator);
    }

    @Override // j$.util.stream.d, java.util.concurrent.CountedCompleter
    public final void onCompletion(CountedCompleter countedCompleter) {
        h2 h2VarE0;
        d dVar = this.f25080d;
        if (dVar != null) {
            if (this.j) {
                t8 t8Var = (t8) dVar;
                long j = t8Var.f25306l;
                this.f25306l = j;
                if (j == t8Var.f25305k) {
                    this.f25306l = j + ((t8) this.f25081e).f25306l;
                }
            }
            t8 t8Var2 = (t8) dVar;
            long j10 = t8Var2.f25305k;
            t8 t8Var3 = (t8) this.f25081e;
            this.f25305k = j10 + t8Var3.f25305k;
            if (t8Var2.f25305k == 0) {
                h2VarE0 = (h2) t8Var3.f25082f;
            } else {
                h2VarE0 = t8Var3.f25305k == 0 ? (h2) t8Var2.f25082f : w3.e0(this.f25303h.M0(), (h2) ((t8) this.f25080d).f25082f, (h2) ((t8) this.f25081e).f25082f);
            }
            h2 h2VarI = h2VarE0;
            if (b() && this.j) {
                h2VarI = h2VarI.i(this.f25306l, h2VarI.count(), this.f25304i);
            }
            this.f25082f = h2VarI;
        }
        super.onCompletion(countedCompleter);
    }
}
