package j$.util.stream;

import j$.util.Objects;
import java.util.function.DoubleConsumer;
import java.util.function.IntConsumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class z4 extends i5 {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ int f25389b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public boolean f25390c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Object f25391d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ a f25392e;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z4(g1 g1Var, m5 m5Var) {
        super(m5Var);
        this.f25392e = g1Var;
        m5 m5Var2 = this.f25141a;
        Objects.requireNonNull(m5Var2);
        this.f25391d = new j$.util.n0(m5Var2, 1);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z4(v0 v0Var, m5 m5Var) {
        super(m5Var);
        this.f25392e = v0Var;
        m5 m5Var2 = this.f25141a;
        Objects.requireNonNull(m5Var2);
        this.f25391d = new j$.util.j0(m5Var2, 1);
    }

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public z4(x xVar, m5 m5Var) {
        super(m5Var);
        this.f25392e = xVar;
        m5 m5Var2 = this.f25141a;
        Objects.requireNonNull(m5Var2);
        this.f25391d = new j$.util.f0(m5Var2, 1);
    }

    @Override // java.util.function.Consumer
    /* JADX INFO: renamed from: accept */
    public final void n(Object obj) throws Exception {
        switch (this.f25389b) {
            case 0:
                j$.util.n0 n0Var = (j$.util.n0) this.f25391d;
                n1 n1Var = (n1) ((j$.util.q) ((g1) this.f25392e).f25117t).apply(obj);
                if (n1Var != null) {
                    try {
                        if (this.f25390c) {
                            j$.util.b1 b1VarSpliterator = n1Var.sequential().spliterator();
                            while (!this.f25141a.e() && b1VarSpliterator.tryAdvance((LongConsumer) n0Var)) {
                            }
                        } else {
                            n1Var.sequential().forEach(n0Var);
                        }
                    } catch (Throwable th2) {
                        try {
                            n1Var.close();
                            break;
                        } catch (Throwable th3) {
                            th2.addSuppressed(th3);
                        }
                        throw th2;
                    }
                    break;
                }
                if (n1Var != null) {
                    n1Var.close();
                    return;
                }
                return;
            case 1:
                j$.util.j0 j0Var = (j$.util.j0) this.f25391d;
                IntStream intStream = (IntStream) ((j$.util.q) ((v0) this.f25392e).f25333t).apply(obj);
                if (intStream != null) {
                    try {
                        if (this.f25390c) {
                            j$.util.y0 y0VarSpliterator = intStream.sequential().spliterator();
                            while (!this.f25141a.e() && y0VarSpliterator.tryAdvance((IntConsumer) j0Var)) {
                            }
                        } else {
                            intStream.sequential().forEach(j0Var);
                        }
                    } catch (Throwable th4) {
                        try {
                            intStream.close();
                            break;
                        } catch (Throwable th5) {
                            th4.addSuppressed(th5);
                        }
                        throw th4;
                    }
                    break;
                }
                if (intStream != null) {
                    intStream.close();
                    return;
                }
                return;
            default:
                j$.util.f0 f0Var = (j$.util.f0) this.f25391d;
                e0 e0Var = (e0) ((j$.util.q) ((x) this.f25392e).f25366t).apply(obj);
                if (e0Var != null) {
                    try {
                        if (this.f25390c) {
                            j$.util.v0 v0VarSpliterator = e0Var.sequential().spliterator();
                            while (!this.f25141a.e() && v0VarSpliterator.tryAdvance((DoubleConsumer) f0Var)) {
                            }
                        } else {
                            e0Var.sequential().forEach(f0Var);
                        }
                    } catch (Throwable th6) {
                        try {
                            e0Var.close();
                            break;
                        } catch (Throwable th7) {
                            th6.addSuppressed(th7);
                        }
                        throw th6;
                    }
                    break;
                }
                if (e0Var != null) {
                    e0Var.close();
                    return;
                }
                return;
        }
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public final void c(long j) {
        switch (this.f25389b) {
            case 0:
                this.f25141a.c(-1L);
                break;
            case 1:
                this.f25141a.c(-1L);
                break;
            default:
                this.f25141a.c(-1L);
                break;
        }
    }

    @Override // j$.util.stream.i5, j$.util.stream.m5
    public final boolean e() {
        switch (this.f25389b) {
            case 0:
                this.f25390c = true;
                break;
            case 1:
                this.f25390c = true;
                break;
            default:
                this.f25390c = true;
                break;
        }
        return this.f25141a.e();
    }
}
