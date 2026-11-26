package j$.util.stream;

import java.util.function.IntPredicate;

/* JADX INFO: loaded from: classes2.dex */
public final class l8 extends g5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f25201b;

    public l8(f6 f6Var, m5 m5Var) {
        super(m5Var);
        this.f25201b = true;
    }

    @Override // j$.util.stream.k5, j$.util.stream.m5
    public final void accept(int i10) {
        if (this.f25201b) {
            IntPredicate intPredicate = null;
            intPredicate.test(i10);
            throw null;
        }
    }

    @Override // j$.util.stream.g5, j$.util.stream.m5
    public final void c(long j) {
        this.f25121a.c(-1L);
    }

    @Override // j$.util.stream.g5, j$.util.stream.m5
    public final boolean e() {
        return !this.f25201b || this.f25121a.e();
    }
}
