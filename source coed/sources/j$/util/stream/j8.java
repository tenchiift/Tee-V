package j$.util.stream;

import j$.util.Spliterator;
import java.util.function.IntFunction;
import java.util.function.Predicate;

/* JADX INFO: loaded from: classes2.dex */
public final class j8 extends c5 implements r8 {

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final /* synthetic */ int f25161s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public final /* synthetic */ Predicate f25162t;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public /* synthetic */ j8(e5 e5Var, int i10, Predicate predicate, int i11) {
        super(e5Var, i10);
        this.f25161s = i11;
        this.f25162t = predicate;
    }

    @Override // j$.util.stream.a
    public final h2 N0(w3 w3Var, Spliterator spliterator, IntFunction intFunction) {
        switch (this.f25161s) {
            case 0:
                return (h2) new u8(this, w3Var, spliterator, intFunction).invoke();
            default:
                return (h2) new t8(this, w3Var, spliterator, intFunction).invoke();
        }
    }

    @Override // j$.util.stream.a
    public final Spliterator O0(a aVar, Spliterator spliterator) {
        switch (this.f25161s) {
            case 0:
                return z6.ORDERED.l(aVar.f25024m) ? N0(aVar, spliterator, new c1(5)).spliterator() : new y8(aVar.H0(spliterator), this.f25162t, 1);
            default:
                return z6.ORDERED.l(aVar.f25024m) ? N0(aVar, spliterator, new c1(5)).spliterator() : new y8(aVar.H0(spliterator), this.f25162t, 0);
        }
    }

    @Override // j$.util.stream.a
    public final m5 Q0(int i10, m5 m5Var) {
        switch (this.f25161s) {
            case 0:
                return new m(this, m5Var);
            default:
                return new k8(this, m5Var, false);
        }
    }

    @Override // j$.util.stream.r8
    public s8 h(z1 z1Var, boolean z10) {
        return new k8(this, z1Var, z10);
    }
}
