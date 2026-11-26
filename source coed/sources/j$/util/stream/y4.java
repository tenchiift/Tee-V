package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.CountedCompleter;

/* JADX INFO: loaded from: classes2.dex */
public final class y4 extends d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final w3 f25381h;

    public y4(w3 w3Var, w3 w3Var2, Spliterator spliterator) {
        super(w3Var2, spliterator);
        this.f25381h = w3Var;
    }

    public y4(y4 y4Var, Spliterator spliterator) {
        super(y4Var, spliterator);
        this.f25381h = y4Var.f25381h;
    }

    @Override // j$.util.stream.d
    public final Object a() {
        w3 w3Var = this.f25077a;
        r4 r4VarE0 = this.f25381h.E0();
        w3Var.F0(this.f25078b, r4VarE0);
        return r4VarE0;
    }

    @Override // j$.util.stream.d
    public final d c(Spliterator spliterator) {
        return new y4(this, spliterator);
    }

    @Override // j$.util.stream.d, java.util.concurrent.CountedCompleter
    public final void onCompletion(CountedCompleter countedCompleter) {
        d dVar = this.f25080d;
        if (dVar != null) {
            r4 r4Var = (r4) ((y4) dVar).f25082f;
            r4Var.j((r4) ((y4) this.f25081e).f25082f);
            this.f25082f = r4Var;
        }
        super.onCompletion(countedCompleter);
    }
}
