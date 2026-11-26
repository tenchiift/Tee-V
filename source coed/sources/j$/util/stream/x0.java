package j$.util.stream;

import j$.util.Objects;
import java.util.function.IntConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class x0 extends g5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f25367b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j$.util.j0 f25368c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ v0 f25369d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public x0(v0 v0Var, m5 m5Var) {
        super(m5Var);
        this.f25369d = v0Var;
        m5 m5Var2 = this.f25121a;
        Objects.requireNonNull(m5Var2);
        this.f25368c = new j$.util.j0(m5Var2, 1);
    }

    @Override // j$.util.stream.k5, j$.util.stream.m5
    public final void accept(int i10) throws Exception {
        IntStream intStream = (IntStream) ((m0) this.f25369d.f25333t).apply(i10);
        if (intStream != null) {
            try {
                boolean z10 = this.f25367b;
                j$.util.j0 j0Var = this.f25368c;
                if (z10) {
                    j$.util.y0 y0VarSpliterator = intStream.sequential().spliterator();
                    while (!this.f25121a.e() && y0VarSpliterator.tryAdvance((IntConsumer) j0Var)) {
                    }
                } else {
                    intStream.sequential().forEach(j0Var);
                }
            } catch (Throwable th2) {
                try {
                    intStream.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        }
        if (intStream != null) {
            intStream.close();
        }
    }

    @Override // j$.util.stream.g5, j$.util.stream.m5
    public final void c(long j) {
        this.f25121a.c(-1L);
    }

    @Override // j$.util.stream.g5, j$.util.stream.m5
    public final boolean e() {
        this.f25367b = true;
        return this.f25121a.e();
    }
}
