package j$.util.stream;

import java.util.function.DoublePredicate;

/* JADX INFO: loaded from: classes2.dex */
public final class q8 extends f5 implements s8 {
    public q8(e6 e6Var, m5 m5Var, boolean z10) {
        super(m5Var);
    }

    @Override // j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) {
        DoublePredicate doublePredicate = null;
        doublePredicate.test(d10);
        throw null;
    }

    @Override // j$.util.stream.s8
    public final long h() {
        return 0L;
    }
}
