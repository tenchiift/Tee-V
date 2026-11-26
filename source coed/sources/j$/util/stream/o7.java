package j$.util.stream;

import j$.util.Objects;
import j$.util.Spliterator;
import java.util.function.Consumer;
import java.util.function.LongConsumer;

/* JADX INFO: loaded from: classes2.dex */
public final class o7 extends b7 implements j$.util.b1 {
    @Override // j$.util.stream.b7
    public final void d() {
        t6 t6Var = new t6();
        this.f25053h = t6Var;
        Objects.requireNonNull(t6Var);
        this.f25050e = this.f25047b.G0(new n7(t6Var, 1));
        this.f25051f = new j$.util.q(12, this);
    }

    @Override // j$.util.stream.b7
    public final b7 e(Spliterator spliterator) {
        return new o7(this.f25047b, spliterator, this.f25046a);
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ void forEachRemaining(Consumer consumer) {
        j$.util.e.c(this, consumer);
    }

    @Override // j$.util.e1
    public final void forEachRemaining(LongConsumer longConsumer) {
        if (this.f25053h != null || this.f25054i) {
            while (tryAdvance(longConsumer)) {
            }
            return;
        }
        Objects.requireNonNull(longConsumer);
        c();
        Objects.requireNonNull(longConsumer);
        n7 n7Var = new n7(longConsumer, 0);
        this.f25047b.F0(this.f25049d, n7Var);
        this.f25054i = true;
    }

    @Override // j$.util.Spliterator
    public final /* synthetic */ boolean tryAdvance(Consumer consumer) {
        return j$.util.e.h(this, consumer);
    }

    @Override // j$.util.e1
    public final boolean tryAdvance(LongConsumer longConsumer) {
        Objects.requireNonNull(longConsumer);
        boolean zA = a();
        if (zA) {
            t6 t6Var = (t6) this.f25053h;
            long j = this.f25052g;
            int iR = t6Var.r(j);
            longConsumer.accept((t6Var.f25062c == 0 && iR == 0) ? ((long[]) t6Var.f25339e)[(int) j] : ((long[][]) t6Var.f25340f)[iR][(int) (j - t6Var.f25063d[iR])]);
        }
        return zA;
    }

    @Override // j$.util.stream.b7, j$.util.Spliterator
    public final Spliterator trySplit() {
        return (j$.util.b1) super.trySplit();
    }

    @Override // j$.util.stream.b7, j$.util.Spliterator
    public final j$.util.b1 trySplit() {
        return (j$.util.b1) super.trySplit();
    }

    @Override // j$.util.stream.b7, j$.util.Spliterator
    public final j$.util.e1 trySplit() {
        return (j$.util.b1) super.trySplit();
    }
}
