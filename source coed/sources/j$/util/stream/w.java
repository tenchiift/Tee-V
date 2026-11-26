package j$.util.stream;

import j$.util.Objects;
import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class w extends f5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public boolean f25344b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final j$.util.f0 f25345c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ x f25346d;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public w(x xVar, m5 m5Var) {
        super(m5Var);
        this.f25346d = xVar;
        m5 m5Var2 = this.f25108a;
        Objects.requireNonNull(m5Var2);
        this.f25345c = new j$.util.f0(m5Var2, 1);
    }

    @Override // j$.util.stream.j5, java.util.function.DoubleConsumer
    public final void accept(double d10) throws Exception {
        e0 e0Var = (e0) ((j$.util.q) this.f25346d.f25366t).apply(d10);
        if (e0Var != null) {
            try {
                boolean z10 = this.f25344b;
                j$.util.f0 f0Var = this.f25345c;
                if (z10) {
                    j$.util.v0 v0VarSpliterator = e0Var.sequential().spliterator();
                    while (!this.f25108a.e() && v0VarSpliterator.tryAdvance((DoubleConsumer) f0Var)) {
                    }
                } else {
                    e0Var.sequential().forEach(f0Var);
                }
            } catch (Throwable th2) {
                try {
                    e0Var.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        }
        if (e0Var != null) {
            e0Var.close();
        }
    }

    @Override // j$.util.stream.f5, j$.util.stream.m5
    public final void c(long j) {
        this.f25108a.c(-1L);
    }

    @Override // j$.util.stream.f5, j$.util.stream.m5
    public final boolean e() {
        this.f25344b = true;
        return this.f25108a.e();
    }
}
