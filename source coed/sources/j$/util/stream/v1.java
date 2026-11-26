package j$.util.stream;

import j$.util.Spliterator;
import java.util.concurrent.atomic.AtomicReference;
import java.util.function.Supplier;

/* JADX INFO: loaded from: classes2.dex */
public final class v1 extends b {
    public final j$.util.concurrent.t j;

    public v1(j$.util.concurrent.t tVar, a aVar, Spliterator spliterator) {
        super(aVar, spliterator);
        this.j = tVar;
    }

    public v1(v1 v1Var, Spliterator spliterator) {
        super(v1Var, spliterator);
        this.j = v1Var.j;
    }

    @Override // j$.util.stream.d
    public final Object a() {
        w3 w3Var = this.f25077a;
        t1 t1Var = (t1) ((Supplier) this.j.f24914c).get();
        w3Var.F0(this.f25078b, t1Var);
        boolean z10 = t1Var.f25297b;
        if (z10 == ((u1) this.j.f24913b).f25312b) {
            Boolean boolValueOf = Boolean.valueOf(z10);
            AtomicReference atomicReference = this.f25040h;
            while (!atomicReference.compareAndSet(null, boolValueOf) && atomicReference.get() == null) {
            }
        }
        return null;
    }

    @Override // j$.util.stream.d
    public final d c(Spliterator spliterator) {
        return new v1(this, spliterator);
    }

    @Override // j$.util.stream.b
    public final Object h() {
        return Boolean.valueOf(!((u1) this.j.f24913b).f25312b);
    }
}
