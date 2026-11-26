package j$.util.stream;

import java.util.function.LongPredicate;

/* JADX INFO: loaded from: classes2.dex */
public final class n8 extends h5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f25231b;

    public n8(g6 g6Var, m5 m5Var) {
        super(m5Var);
        this.f25231b = true;
    }

    @Override // j$.util.stream.l5, j$.util.stream.m5
    public final void accept(long j) {
        if (this.f25231b) {
            LongPredicate longPredicate = null;
            longPredicate.test(j);
            throw null;
        }
    }

    @Override // j$.util.stream.h5, j$.util.stream.m5
    public final void c(long j) {
        this.f25130a.c(-1L);
    }

    @Override // j$.util.stream.h5, j$.util.stream.m5
    public final boolean e() {
        return !this.f25231b || this.f25130a.e();
    }
}
