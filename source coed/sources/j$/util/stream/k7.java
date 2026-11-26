package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.function.Consumer;
import java.util.function.DoubleConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class k7 extends b7 implements j$.util.v0 {
    @Override // j$.util.stream.b7
    public final void d() {
        p6 p6Var = new p6();
        this.f25053h = p6Var;
        Objects.requireNonNull(p6Var);
        this.f25050e = this.f25047b.G0(new j7(p6Var, 1));
        this.f25051f = new j$.util.q(10, this);
    }

    @Override // j$.util.stream.b7
    public final b7 e(Spliterator spliterator) {
        return new k7(this.f25047b, spliterator, this.f25046a);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.a(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(DoubleConsumer doubleConsumer) {
        if (this.f25053h != null || this.f25054i) {
            while (tryAdvance(doubleConsumer)) {
            }
            return;
        }
        Objects.requireNonNull(doubleConsumer);
        c();
        Objects.requireNonNull(doubleConsumer);
        j7 j7Var = new j7(doubleConsumer, 0);
        this.f25047b.F0(this.f25049d, j7Var);
        this.f25054i = true;
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return j$.util.e.f(this, consumer);
    }

    @Override // j$.util.e1
    public final boolean tryAdvance(DoubleConsumer doubleConsumer) {
        Objects.requireNonNull(doubleConsumer);
        boolean zA = a();
        if (zA) {
            p6 p6Var = (p6) this.f25053h;
            long j = this.f25052g;
            int iR = p6Var.r(j);
            doubleConsumer.accept((p6Var.f25062c == 0 && iR == 0) ? ((double[]) p6Var.f25339e)[(int) j] : ((double[][]) p6Var.f25340f)[iR][(int) (j - p6Var.f25063d[iR])]);
        }
        return zA;
    }

    @Override // j$.util.stream.b7, j$.util.Spliterator
    public final Spliterator trySplit() {
        return (j$.util.v0) super.trySplit();
    }

    @Override // j$.util.stream.b7, j$.util.Spliterator
    public final j$.util.e1 trySplit() {
        return (j$.util.v0) super.trySplit();
    }

    @Override // j$.util.stream.b7, j$.util.Spliterator
    public final j$.util.v0 trySplit() {
        return (j$.util.v0) super.trySplit();
    }
}
