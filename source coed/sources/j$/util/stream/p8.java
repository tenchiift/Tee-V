package j$.util.stream;

import java.util.function.DoublePredicate;

/* JADX INFO: loaded from: classes2.dex */
public final class p8 extends f5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f25254b;

    public p8(e6 e6Var, m5 m5Var) {
        super(m5Var);
        this.f25254b = true;
    }

    @Override // j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) {
        if (this.f25254b) {
            DoublePredicate doublePredicate = null;
            doublePredicate.test(d10);
            throw null;
        }
    }

    @Override // j$.util.stream.f5, j$.util.stream.m5
    public final void c(long j) {
        this.f25108a.c(-1L);
    }

    @Override // j$.util.stream.f5, j$.util.stream.m5
    public final boolean e() {
        return !this.f25254b || this.f25108a.e();
    }
}
