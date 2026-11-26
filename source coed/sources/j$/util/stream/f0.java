package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.Predicate;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public final class f0 implements g8 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f25099a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f25100b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Predicate f25101c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Supplier f25102d;

    public f0(boolean z10, a7 a7Var, Object obj, Predicate predicate, Supplier supplier) {
        this.f25099a = (z10 ? 0 : z6.f25405r) | z6.u;
        this.f25100b = obj;
        this.f25101c = predicate;
        this.f25102d = supplier;
    }

    @Override // j$.util.stream.g8
    public final Object f(a aVar, Spliterator spliterator) {
        h8 h8Var = (h8) this.f25102d.get();
        aVar.F0(spliterator, h8Var);
        Object obj = h8Var.get();
        return obj != null ? obj : this.f25100b;
    }

    @Override // j$.util.stream.g8
    public final Object i(w3 w3Var, Spliterator spliterator) {
        a aVar = (a) w3Var;
        return new l0(this, z6.ORDERED.l(aVar.f25024m), aVar, spliterator).invoke();
    }

    @Override // j$.util.stream.g8
    public final int v() {
        return this.f25099a;
    }
}
