package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.CountedCompleter;
import java.util.function.BinaryOperator;
import java.util.function.LongFunction;

/* JADX INFO: loaded from: classes2.dex */
public class n2 extends d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final w3 f25215h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final LongFunction f25216i;
    public final BinaryOperator j;

    public n2(n2 n2Var, Spliterator spliterator) {
        super(n2Var, spliterator);
        this.f25215h = n2Var.f25215h;
        this.f25216i = n2Var.f25216i;
        this.j = n2Var.j;
    }

    public n2(w3 w3Var, Spliterator spliterator, LongFunction longFunction, BinaryOperator binaryOperator) {
        super(w3Var, spliterator);
        this.f25215h = w3Var;
        this.f25216i = longFunction;
        this.j = binaryOperator;
    }

    @Override // j$.util.stream.d
    public d c(Spliterator spliterator) {
        return new n2(this, spliterator);
    }

    @Override // j$.util.stream.d
    /* JADX INFO: renamed from: f, reason: merged with bridge method [inline-methods] */
    public final h2 a() {
        z1 z1Var = (z1) this.f25216i.apply(this.f25215h.k0(this.f25078b));
        this.f25215h.F0(this.f25078b, z1Var);
        return z1Var.build();
    }

    @Override // j$.util.stream.d, java.util.concurrent.CountedCompleter
    public final void onCompletion(CountedCompleter countedCompleter) {
        d dVar = this.f25080d;
        if (dVar != null) {
            this.f25082f = (h2) this.j.apply((h2) ((n2) dVar).f25082f, (h2) ((n2) this.f25081e).f25082f);
        }
        super.onCompletion(countedCompleter);
    }
}
